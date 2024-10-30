using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Services
{
    public interface IFormService
    {
        public Task<List<CompanyFormResponse>> GetFormsFromBAUAsync(string? searchFilter, List<int> industryId, int? pageIndex, int? pageSize);
        public Task DeleteFormAsync(int ruleId, int id);
        public Task UpdateFormAsync(FormRequest input);
        public Task AddFormAsync(FormRequest input);
        public Task<List<IdNameResponse>> GetIndustriesAsync(string? searchFilter, int? pageIndex, int? pageSize);
    }

    public class FormService : IFormService
    {
        private readonly AppDbContext _context;
        private readonly IOperationContext _operationContext;
        private readonly InternalApiClient _internalApiClient;

        public FormService(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _context = context;
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        public async Task<List<CompanyFormResponse>> GetFormsFromBAUAsync(string? searchFilter, List<int> industryId, int? pageIndex, int? pageSize)
        {
            pageIndex = pageIndex.GetValueOrDefault() < 1 ? 1 : pageIndex;
            pageSize = pageSize.GetValueOrDefault() <= 0 ? 50 : pageSize;

            var response = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(searchFilter, industryId, 0, 0, _operationContext.Company.TenantId);
            if (response == null) return [];
            var data = response.Select(item => new CompanyFormResponse()
            {
                FormId = item.Id,
                Name = item.Name,
                UniqueId = item.UniqueId,
                Type = item.FormRefNo,
                ReviewUrl = item.FormReviewUrl,
                IsAsset = item.IsAsset,
                IsVisit = item.IsVisit,
                Industry = item.Industry,
            }).ToList();
            return data;
        }

        public async Task<List<IdNameResponse>> GetIndustriesAsync(string? searchFilter, int? pageIndex, int? pageSize)
        {
            pageIndex = pageIndex.GetValueOrDefault() < 1 ? 1 : pageIndex;
            pageSize = pageSize.GetValueOrDefault() <= 0 ? 50 : pageSize;
            var response = await _internalApiClient.Tenancy_SmartForm_GetIndustriesAsync(searchFilter, 0, 0, _operationContext.Company.TenantId);
            if (response == null)
            {
                return [];
            }
            var data = response.Items.Select(item => new IdNameResponse()
            {
                Id = item.Id,
                Name = item.Name,
                UniqueId = item.UniqueId,
            }).ToList();
            return data;
        }

        public async Task DeleteFormAsync(int ruleId, int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var form = await _context.Forms.Where(form => form.TenantId == tenantId && form.Id == id).FirstOrDefaultAsync();
            //if (form == null)
            //{
            //    return NotFound();
            //}

            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == ruleId).FirstOrDefaultAsync();

            //if (rule == null)
            //{
            //    return NotFound();
            //}

            var forms = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == ruleId).ToListAsync();
            bool _shouldRemoveRule = forms.IsNullOrEmpty() || forms.All(form => form.Id == id);

            _context.Forms.Remove(form);
            if (_shouldRemoveRule)
            {
                _context.Rules.Remove(rule);
            }

            await _context.SaveChangesAsync();
        }

        public async Task UpdateFormAsync(FormRequest input)
        {
            var tenantId = _operationContext.Company.TenantId;
            var form = _context.Forms.Where(form => form.TenantId == tenantId && form.Id == input.Id).FirstOrDefault();

            //if (form == null)
            //{
            //    return NotFound();
            //}

            form.IsRequiredOnAsset = input.IsRequiredOnAsset;
            form.IsRequiredOnVisit = input.IsRequiredOnVisit;
            form.ShowOns = input.ShowOns;

            await _context.SaveChangesAsync();
        }

        public async Task AddFormAsync(FormRequest input)
        {
            var form = new Form()
            {
                FormId = input.FormId,
                RuleId = input.RuleId,
                IsRequiredOnAsset = input.IsRequiredOnAsset,
                IsRequiredOnVisit = input.IsRequiredOnVisit,
                TenantId = _operationContext.Company.TenantId,
                ShowOns = input.ShowOns
            };
            _context.Forms.Add(form);

            await _context.SaveChangesAsync();
        }
    }
}
