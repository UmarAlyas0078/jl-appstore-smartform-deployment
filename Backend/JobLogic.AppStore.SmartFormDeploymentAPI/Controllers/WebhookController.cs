using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Text.Json;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [ApiExplorerSettings(IgnoreApi = true)]
    public class WebhookController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;
        private readonly AppDbContext _context;
        private readonly ILogger<WebhookController> _logger;

        public WebhookController(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext, ILogger<WebhookController> logger)
        {
            _context = context;
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
            _logger = logger;
        }

        [HttpPost]
        public async Task<IActionResult> Post([FromBody] WebhookPayload payload)
        {
            try
            {
                var payloadString = payload.WebhookPayloadString;
                switch (payload.WebhookEvent)
                {
                    case WebhookEvent.MarketAppIntegration_JobCreatedEvent:
                        var jobCreatedEvent = JsonSerializer.Deserialize<JobCreatedEvent>(payloadString);
                        if (jobCreatedEvent != null)
                        {
                            await HandleJobChanged(jobCreatedEvent.JobUniqueId);
                        }
                        return Ok();
                    case WebhookEvent.MarketAppIntegration_JobUpdatedEvent:
                        var jobUpdatedEvent = JsonSerializer.Deserialize<JobUpdatedEvent>(payloadString);
                        if (jobUpdatedEvent != null)
                        {
                            await HandleJobChanged(jobUpdatedEvent.UniqueId);
                        }
                        return Ok();
                    case WebhookEvent.MarketAppIntegration_JobAssetAsignedEvent:
                        var jobAssetAssignedEvent = JsonSerializer.Deserialize<JobAssetChangedEvent>(payloadString);
                        if (jobAssetAssignedEvent != null)
                        {
                            await HandleJobChanged(jobAssetAssignedEvent.JobUniqueId);
                        }
                        return Ok();
                    case WebhookEvent.MarketAppIntegration_FormUndeployedEvent:
                        var formUndeployedEvent = JsonSerializer.Deserialize<FormUndeployedEvent>(payloadString);
                        if (formUndeployedEvent != null)
                        {
                            await HandleFormUndeployed(formUndeployedEvent.FormUniqueIds);
                        }
                        return new OkResult();
                    default:
                        return new OkResult();
                }
            }
            catch (Exception ex)
            {
                var errorMessage = $"An error occurred while processing the event {payload.WebhookEvent} with payload: {payload.WebhookPayloadString}";
                _logger.LogError(ex, errorMessage);
                return StatusCode(StatusCodes.Status500InternalServerError);
            }
        }

        private async Task<List<Rule>> FindRulesAsync(JobResponseModel jobInfo)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rules = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId).ToListAsync();
            var result = rules.Where(rule =>
                    (rule.CustomerId == null || rule.CustomerId == jobInfo.CustomerId) &&
                    (rule.SiteId == null || rule.SiteId == jobInfo.SiteId) &&
                    (rule.TradeGuids.IsNullOrEmpty() || jobInfo.TradeGuids.Any(tradeGuid => rule.TradeGuids.Contains(tradeGuid))) &&
                    (rule.JobTypeIds.IsNullOrEmpty() || rule.JobTypeIds.Contains(jobInfo.JobTypeId)) &&
                    (rule.AssetClassId == null || jobInfo.AssetClassIds.Contains(rule.AssetClassId.GetValueOrDefault()))
                    )
                .Select(rule => new Rule { Id = rule.Id, Forms = rule.Forms }).ToList();

            return result;
        }

        private async Task<JobInfoDTO> FindFormIdsAsync(Guid jobUniqueId)
        {
            var tenantId = _operationContext.Company.TenantId;
            var jobInfo = await _internalApiClient.Tenancy_SmartForm_GetJobInfoAsync(jobUniqueId, tenantId);

            var rules = await FindRulesAsync(jobInfo);

            var forms = rules.SelectMany(rule => rule.Forms.Select(form => new FormInfoDTO()
            {
                FormId = form.FormId,
                IsRequiredOnAsset = form.IsRequiredOnAsset,
                IsRequiredOnVisit = form.IsRequiredOnVisit,
                ShowOns = form.ShowOns
            })).ToList();

            return new JobInfoDTO() { Forms = forms, UniqueId = jobUniqueId, JobId = jobInfo.Id };
        }

        private async Task HandleJobChanged(Guid jobUniqueId)
        {
            var jobInfo = await FindFormIdsAsync(jobUniqueId);
            await AssignFormsToJob(jobInfo.JobId, jobInfo.UniqueId, jobInfo.Forms);
        }

        private async Task HandleFormUndeployed(List<Guid> formGuids)
        {
            if (!formGuids.IsNullOrEmpty())
            {
                await RemoveFormsFromRuleAsync(formGuids);
            }
        }

        private async Task AssignFormsToJob(int jobId, Guid uniqueId, List<FormInfoDTO> forms)
        {
            if (forms.IsNullOrEmpty())
            {
                return;
            }
            await _internalApiClient.Tenancy_SmartForm_AssignFormsToJobAsync(_operationContext.Company.TenantId, new AssignFormsToJobRequest()
            {
                JobID = jobId,
                JobUniqueId = uniqueId,
                Forms = forms.ConvertAll(form => new AssignFormDetailRequest()
                {
                    FormID = form.FormId,
                    ShowOns = form.ShowOns.ConvertAll(so => (CompanyFormShowOnTypes)so),
                    IsRequiredOnAsset = form.IsRequiredOnAsset,
                    IsRequiredOnVisit = form.IsRequiredOnVisit,
                })
            });
        }

        private async Task RemoveFormsFromRuleAsync(List<Guid> formGuids)
        {
            var tenantId = _operationContext.Company.TenantId;
            
            var companyForms = (await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, 0, 0, tenantId))
                .Where(form => formGuids.Contains(form.UniqueId));

            var forms = await _context.Forms.Where(form => form.TenantId == tenantId).ToListAsync();
            forms = forms?.Where(frm => companyForms.Any(cf => cf.Id == frm.FormId)).ToList() ?? [];
            var ruleIDs = forms.ConvertAll(form => form.RuleId);

            if (forms?.Count > 0)
            {
                forms.ForEach(form => _context.Forms.Remove(form));
                var formIds = forms.ConvertAll(f => f.FormId);

                foreach (var ruleId in ruleIDs)
                {
                    var formsOfRule = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == ruleId).ToListAsync();
                    bool anyOtherFormsInRule = formsOfRule.Any(frm => !formIds.Contains(frm.FormId));

                    if (!anyOtherFormsInRule)
                    {
                        var rule = _context.Rules.FirstOrDefault(rule => rule.TenantId == tenantId && rule.Id == ruleId);
                        if (rule != null)
                            _context.Rules.Remove(rule);
                    }
                }
                await _context.SaveChangesAsync();
            }
        }
    }
}
