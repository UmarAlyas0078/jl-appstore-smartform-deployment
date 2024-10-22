using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Data;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class FormController : ControllerBase
    {
        private readonly AppDbContext _context;
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public FormController(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _context = context;
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpGet("GetCompanyForms")]
        public async Task<ActionResult<List<CompanyFormResponse>>> GetFormsFromBAUAsync(string? searchFilter, int? pageIndex, int? pageSize)
        {
            pageIndex = pageIndex.GetValueOrDefault() < 1 ? 1 : pageIndex;
            pageSize = pageSize.GetValueOrDefault() <= 0 ? 50 : pageSize;

            var response = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(searchFilter, 0, 0, _operationContext.Company.TenantId);
            if (response == null) return Ok(new SearchResponse<List<CompanyFormResponse>>());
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
            return Ok(new SearchResponse<List<CompanyFormResponse>>()
            {
                Data = data.Paginate(pageIndex, pageSize),
                Total = data.Count,
                CurrentPage = pageIndex.GetValueOrDefault(),
                PageSize = pageSize.GetValueOrDefault(),
            });
        }

        [HttpDelete("{ruleId}/{id}")]
        public async Task<ActionResult> DeleteFormAsync(int ruleId, int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var form = await _context.Forms.Where(form => form.TenantId == tenantId && form.Id == id).FirstOrDefaultAsync();
            if (form == null)
            {
                return NotFound();
            }

            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == ruleId).FirstOrDefaultAsync();

            if (rule == null)
            {
                return NotFound();
            }

            var forms = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == ruleId).ToListAsync();
            bool _shouldRemoveRule = forms.IsNullOrEmpty() || forms.All(form => form.Id == id);

            _context.Forms.Remove(form);
            if (_shouldRemoveRule)
            {
                _context.Rules.Remove(rule);
            }

            await _context.SaveChangesAsync();

            return Ok();
        }

        [HttpPut]
        public async Task<ActionResult> UpdateFormAsync([FromBody] FormRequest input)
        {
            var tenantId = _operationContext.Company.TenantId;
            var form = _context.Forms.Where(form => form.TenantId == tenantId && form.Id == input.Id).FirstOrDefault();

            if (form == null)
            {
                return NotFound();
            }

            form.IsRequiredOnAsset = input.IsRequiredOnAsset;
            form.IsRequiredOnVisit = input.IsRequiredOnVisit;
            form.ShowOns = input.ShowOns;

            await _context.SaveChangesAsync();
            return Ok();
        }

        [HttpPost()]
        public async Task<ActionResult> AddFormAsync([FromBody] FormRequest input)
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

            return Ok();
        }
    }
}
