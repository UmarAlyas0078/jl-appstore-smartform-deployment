using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Controllers;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using Microsoft.EntityFrameworkCore;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Services
{
    public interface IFormHandleService
    {
        public Task HandleJobChanged(Guid jobUniqueId, Guid tenantId);
        public Task HandleFormUndeployed(List<Guid> formGuids, Guid tenantId);
    }

    public class FormHandleService : IFormHandleService
    {
        private readonly AppDbContext _context;
        //private readonly IOperationContext _operationContext;
        private readonly InternalApiClient _internalApiClient;

        public FormHandleService(AppDbContext context, IProxyClientFactory proxyClientFactory)//, IOperationContext operationContext)
        {
            _context = context;
            //_operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        public async Task HandleJobChanged(Guid jobUniqueId, Guid tenantId)
        {
            var jobInfo = await FindFormIdsAsync(jobUniqueId, tenantId);
            await AssignFormsToJob(jobInfo.JobId, jobInfo.UniqueId, jobInfo.Forms, tenantId);
        }


        public async Task HandleFormUndeployed(List<Guid> formGuids, Guid tenantId)
        {
            if (!formGuids.IsNullOrEmpty())
            {
                await RemoveFormsFromRuleAsync(formGuids, tenantId);
            }
        }

        private async Task<List<Rule>> FindRulesAsync(JobResponseModel jobInfo, Guid tenantId)
        {
            //var tenantId = _operationContext.Company.TenantId;
            var rules = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId).ToListAsync();
            var result = rules.Where(rule =>
                    (rule.CustomerId == null || rule.CustomerId == jobInfo.CustomerId) &&
                    (rule.SiteId == null || rule.SiteId == jobInfo.SiteId) &&
                    (rule.TradeGuids.IsNullOrEmpty() || jobInfo.TradeGuids.Any(tradeGuid => rule.TradeGuids.Contains(tradeGuid))) &&
                    (rule.JobTypeIds.IsNullOrEmpty() || rule.JobTypeIds.Contains(jobInfo.JobTypeId)) &&
                    (rule.AssetClassIds.IsNullOrEmpty() || jobInfo.AssetClassIds.Any(assetClassId => rule.AssetClassIds.Contains(assetClassId)))
                    )
                .Select(rule => new Rule { Id = rule.Id, Forms = rule.Forms }).ToList();
            return result;
        }

        private async Task<JobInfoDTO> FindFormIdsAsync(Guid jobUniqueId, Guid tenantId)
        {
            //var tenantId = _operationContext.Company.TenantId;
            var jobInfo = await _internalApiClient.Tenancy_SmartForm_GetJobInfoAsync(jobUniqueId, tenantId);

            var rules = await FindRulesAsync(jobInfo, tenantId);

            var forms = rules.SelectMany(rule => rule.Forms.Select(form => new FormInfoDTO()
            {
                FormId = form.FormId,
                IsRequiredOnAsset = form.IsRequiredOnAsset,
                IsRequiredOnVisit = form.IsRequiredOnVisit,
                ShowOns = form.ShowOns
            })).ToList();

            return new JobInfoDTO() { Forms = forms, UniqueId = jobUniqueId, JobId = jobInfo.Id };
        }

        private async Task AssignFormsToJob(int jobId, Guid uniqueId, List<FormInfoDTO> forms, Guid tenantId)
        {
            if (forms.IsNullOrEmpty())
            {
                return;
            }
            await _internalApiClient.Tenancy_SmartForm_AssignFormsToJobAsync(tenantId, new AssignFormsToJobRequest()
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

        private async Task RemoveFormsFromRuleAsync(List<Guid> formGuids, Guid tenantId)
        {
            //var tenantId = _operationContext.Company.TenantId;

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
