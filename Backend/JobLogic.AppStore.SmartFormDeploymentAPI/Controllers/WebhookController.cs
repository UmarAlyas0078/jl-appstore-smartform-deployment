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
    public class WebhookController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;
        private readonly AppDbContext _context;

        public WebhookController(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _context = context;
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpPost]
        public async Task Post([FromBody] WebhookPayload payload)
        {
            var payloadString = payload.WebhookPayloadString;
            switch (payload.WebhookEvent)
            {
                case WebhookEvent.MarketAppIntegration_JobCreatedEvent:
                    var jobCreatedEvent = JsonSerializer.Deserialize<JobCreatedEvent>(payloadString);
                    if (jobCreatedEvent != null)
                    {
                        await HandleJobCreated(jobCreatedEvent.JobUniqueId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_JobUpdatedEvent:
                    var jobUpdatedEvent = JsonSerializer.Deserialize<JobUpdatedEvent>(payloadString);
                    if (jobUpdatedEvent != null)
                    {
                        await HandleJobUpdated(jobUpdatedEvent.UniqueId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_JobAssetAsignedEvent:
                    var jobAssetAssignedEvent = JsonSerializer.Deserialize<JobAssetChangedEvent>(payloadString);
                    if (jobAssetAssignedEvent != null)
                    {
                        await HandleJobAssetAsigned(jobAssetAssignedEvent.JobUniqueId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_FormUndeployedEvent:
                    var formUndeployedEvent = JsonSerializer.Deserialize<FormUndeployedEvent>(payloadString);
                    if (formUndeployedEvent != null)
                    {
                        await HandleFormUndeployed(formUndeployedEvent.FormUniqueIds);
                    }
                    return;
                default:
                    return;
            }
        }

        private async Task<List<Rule>> FindRulesAsync(JobResponseModel jobInfo)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rules = await _context.Rules.Where(rule => rule.TenantId == tenantId).ToListAsync();
            var res = rules.Where(rule =>
                    (rule.CustomerId == null || rule.CustomerId == jobInfo.CustomerId) &&
                    (rule.SiteId == null || rule.SiteId == jobInfo.SiteId) &&
                    (rule.TradeGuids.IsNullOrEmpty() || jobInfo.TradeGuids.Any(tradeGuid => rule.TradeGuids.Contains(tradeGuid))) &&
                    (rule.JobTypeIds.IsNullOrEmpty() || rule.JobTypeIds.Contains(jobInfo.JobTypeId)) &&
                    (rule.AssetClassId == null || jobInfo.AssetClassIds.Contains(rule.AssetClassId.GetValueOrDefault()))
                    )
                .Select(rule => new Rule { Id = rule.Id }).ToList();

            return res;
        }

        private async Task<JobInfoDTO> FindFormIdsAsync(Guid jobUniqueId)
        {
            var tenantId = _operationContext.Company.TenantId;
            var jobInfo = await _internalApiClient.Tenancy_SmartForm_GetJobInfoAsync(jobUniqueId, tenantId);

            var rules = await FindRulesAsync(jobInfo);

            List<int> formIds = [];
            rules.ToList().ForEach(rule =>
            {
                var forms = _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == rule.Id).Select(form => form.FormId);
                formIds.AddRange(forms);
            });

            return new JobInfoDTO() { FormIds = formIds.Distinct().ToList(), JobId = jobInfo.Id };
        }

        private async Task HandleJobUpdated(Guid jobUniqueId)
        {
            var jobInfo = await FindFormIdsAsync(jobUniqueId);

            await AssignFormsToJob(jobInfo.JobId, jobInfo.FormIds);
        }

        private async Task HandleJobCreated(Guid jobUniqueId)
        {
            var jobInfo = await FindFormIdsAsync(jobUniqueId);
            await AssignFormsToJob(jobInfo.JobId, jobInfo.FormIds);
        }

        private async Task HandleJobAssetAsigned(Guid jobUniqueId)
        {
            var jobInfo = await FindFormIdsAsync(jobUniqueId);
            await AssignFormsToJob(jobInfo.JobId, jobInfo.FormIds);
        }

        private async Task HandleFormUndeployed(List<Guid> formUniqueIds)
        {
            await RemoveFormsFromRuleAsync(formUniqueIds);
        }

        private async Task AssignFormsToJob(int jobId, List<int> formIds)
        {
            if (formIds.IsNullOrEmpty())
            {
                return;
            }
            await _internalApiClient.Tenancy_SmartForm_AssignFormsToJobAsync(_operationContext.Company.TenantId, new AssignFormsToJobRequest()
            {
                FormIDs = formIds,
                JobID = jobId
            });
        }

        private async Task RemoveFormsFromRuleAsync(List<Guid> formUniqueIds)
        {
            if (formUniqueIds.IsNullOrEmpty())
                return;
            var response = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, 0, 0, _operationContext.Company.TenantId);
            if (response == null)
                return;

            var formIds = response.Where(form => formUniqueIds.Contains(form.UniqueId)).Select(form => form.Id);

            var tenantId = _operationContext.Company.TenantId;
            var forms = await _context.Forms.Where(form => form.TenantId == tenantId).ToListAsync();
            forms = forms.Where(form => formIds.Contains(form.FormId)).ToList();
            var rules = forms?.Select(form => new { RuleID = form.RuleId }).ToList() ?? [];

            if (forms?.Count > 0)
            {
                forms.ForEach(form => _context.Forms.Remove(form));

                foreach (var ruleId in rules)
                {
                    var formsInRule = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == ruleId.RuleID).ToListAsync();
                    var noOtherFormsInRule = formsInRule.IsNullOrEmpty() || formsInRule.All(form => formIds.Contains(form.FormId));

                    if (noOtherFormsInRule)
                    {
                        var rule = _context.Rules.FirstOrDefault(rule => rule.TenantId == tenantId && rule.Id == ruleId.RuleID);
                        if (rule != null)
                            _context.Rules.Remove(rule);
                    }
                }
                await _context.SaveChangesAsync();
            }
        }
    }
}
