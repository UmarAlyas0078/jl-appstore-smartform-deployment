using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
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
            switch (payload.WebhookEvent)
            {
                case WebhookEvent.MarketAppIntegration_JobCreatedEvent:
                    var jobCreatedEvent = JsonSerializer.Deserialize<JobCreatedEvent>(payload.WebhookPayloadString);
                    if (jobCreatedEvent != null)
                    {
                        await HandleJobCreated(jobCreatedEvent.JobId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_JobUpdatedEvent:
                    var jobUpdatedEvent = JsonSerializer.Deserialize<JobUpdatedEvent>(payload.WebhookPayloadString);
                    if (jobUpdatedEvent != null)
                    {
                        await HandleJobUpdated(jobUpdatedEvent.JobId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_JobAssetAsignedEvent:
                    var jobAssetAssignedEvent = JsonSerializer.Deserialize<JobAssetAssignedEvent>(payload.WebhookPayloadString);
                    if (jobAssetAssignedEvent != null)
                    {
                        await HandleJobAssetAsigned(jobAssetAssignedEvent.JobId);
                    }
                    return;
                case WebhookEvent.MarketAppIntegration_FormUndeployedEvent:
                    var formUndeployedEvent = JsonSerializer.Deserialize<FormUndeployedEvent>(payload.WebhookPayloadString);
                    if (formUndeployedEvent != null)
                    {
                        await HandleFormUndeployed(formUndeployedEvent.FormId);
                    }
                    return;
                default:
                    return;
            }
        }

        private async Task<List<Rule>> FindRulesAsync(JobResponseModel jobInfo)
        {
            var tenantId = _operationContext.Company.TenantId;
            var res = await _context.Rules.Where(rule =>
                    rule.TenantId == tenantId &&
                    (rule.CustomerId == null || rule.CustomerId == jobInfo.CustomerId) &&
                    (rule.SiteId == null || rule.SiteId == jobInfo.SiteId) &&
                    (rule.TradeGuids == null || jobInfo.TradeGuids.Any(tradeGuid => rule.TradeGuids.Contains(tradeGuid))) &&
                    (rule.JobTypeIds == null || rule.JobTypeIds.Contains(jobInfo.JobTypeId)) &&
                    (rule.AssetClassId == null || jobInfo.AssetClassIds.Contains(rule.AssetClassId.GetValueOrDefault()))
                    )
                .Select(rule => new Rule { Id = rule.Id }).ToListAsync();

            return res;
        }

        private async Task<List<int>> FindFormIdsAsync(int jobId)
        {
            var tenantId = _operationContext.Company.TenantId;
            var jobInfo = await _internalApiClient.Tenancy_SmartForm_GetJobInfoAsync(jobId, tenantId);

            var rules = await FindRulesAsync(jobInfo);

            List<int> formIds = [];
            rules.ToList().ForEach(rule =>
            {
                var forms = _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == rule.Id).Select(form => form.FormId);
                formIds.AddRange(forms);
            });

            return formIds.Distinct().ToList();
        }

        private async Task HandleJobUpdated(int jobId)
        {
            var formIds = await FindFormIdsAsync(jobId);

            await AssignFormsToJob(jobId, formIds);
        }

        private async Task HandleJobCreated(int jobId)
        {
            var formIds = await FindFormIdsAsync(jobId);
            await AssignFormsToJob(jobId, formIds);
        }

        private async Task HandleJobAssetAsigned(int jobId)
        {
            var formIds = await FindFormIdsAsync(jobId);
            await AssignFormsToJob(jobId, formIds);
        }

        private async Task HandleFormUndeployed(int formId)
        {
            await RemoveFormsFromRuleAsync(formId);
        }

        private async Task AssignFormsToJob(int jobId, List<int> formIds)
        {
            await _internalApiClient.Tenancy_SmartForm_AssignFormsToJobAsync(_operationContext.Company.TenantId, new AssignFormsToJobRequest()
            {
                FormIDs = formIds,
                JobID = jobId
            });
        }

        private async Task RemoveFormsFromRuleAsync(int formID)
        {
            var tenantId = _operationContext.Company.TenantId;
            var forms = await _context.Forms.Where(form => form.TenantId == tenantId && form.FormId == formID).ToListAsync();
            var rules = forms?.Select(form => new { RuleID = form.RuleId }).ToList() ?? [];

            if (forms?.Count > 0)
            {
                forms.ForEach(form => _context.Forms.Remove(form));

                foreach (var ruleId in rules)
                {
                    var formsInRule = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == ruleId.RuleID && form.FormId != formID).AnyAsync();

                    if (!formsInRule)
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
