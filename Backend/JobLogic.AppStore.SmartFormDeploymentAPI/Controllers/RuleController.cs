using JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class RuleController : ControllerBase
    {
        private readonly AppDbContext _context;
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public RuleController(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<RuleResponse>>> GetRules(string? searchFilter)
        {
            var tenantId = _operationContext.Company.TenantId;
            var ruleResponse = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId).ToListAsync() ?? [];

            var assetClassIds = ruleResponse.ConvertAll(a => a.AssetClassId.GetValueOrDefault());
            var customerIds = ruleResponse.ConvertAll(a => a.CustomerId.GetValueOrDefault());
            var siteIds = ruleResponse.ConvertAll(a => a.SiteId.GetValueOrDefault());
            var tradeGuids = ruleResponse.SelectMany(a => a.TradeGuids).ToList();
            var jobTypeIds = ruleResponse.SelectMany(a => a.JobTypeIds).ToList();

            var assetClasses = await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(null, assetClassIds, null, null, tenantId);
            var trades = await _internalApiClient.Tenancy_SmartForm_GetTradesAsync(null, tradeGuids, null, null, tenantId);
            var customers = await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, customerIds, null, null, tenantId);
            var sites = await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(null, siteIds, null, null, null, tenantId);
            var jobTypes = await _internalApiClient.Tenancy_SmartForm_GetJobTypesAsync(null, jobTypeIds, null, null, tenantId);

            var form_Ids = ruleResponse.SelectMany(rule => rule.Forms.Select(form => form.Id));

            var forms = await _context.Forms.Where(form => form_Ids.Contains(form.Id)).ToListAsync();

            var companyForms = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, 0, 0, _operationContext.Company.TenantId);

            var rules = ruleResponse.Select(rule => new RuleResponse()
            {
                Id = rule.Id,
                Name = rule.Name,
                CustomerId = rule.CustomerId,
                AssetClassId = rule.AssetClassId,
                AssetClassName = assetClasses?.Items?.FirstOrDefault(item => item?.Id == rule.AssetClassId)?.Name ?? string.Empty,
                CustomerName = customers?.Items.FirstOrDefault(item => item?.Id == rule.CustomerId)?.Name ?? string.Empty,
                Forms = forms.Where(form => form.RuleId == rule.Id).Select(form => new FormResponse()
                {
                    Id = form.Id,
                    FormId = form.FormId,
                    Name = companyForms?.FirstOrDefault(companyForm => companyForm.Id == form.FormId)?.Name ?? string.Empty,
                    IsRequiredOnAsset = form.IsRequiredOnAsset,
                    IsRequiredOnVisit = form.IsRequiredOnVisit,
                    ShowOns = form.ShowOns.ConvertAll(showOn => new ShowOnResponse() { Name = showOn.ToString(), Id = (int)showOn  }),
                }).ToList(),
                SiteId = rule.SiteId,
                SiteName = sites?.Items.FirstOrDefault(item => item?.Id == rule.SiteId)?.Name ?? string.Empty,
                JobTypes = rule.JobTypeIds.ConvertAll(jobType =>
                {
                    return new IdNameResponse()
                    {
                        Id = jobType,
                        Name = jobTypes?.Items?.FirstOrDefault(item => item.Id == jobType)?.Name ?? string.Empty,
                    };
                }),
                Trades = rule.TradeGuids.ConvertAll(trade =>
                {
                    return new IdNameResponse()
                    {
                        UniqueId = trade,
                        Name = trades?.Items?.FirstOrDefault(item => item.UniqueId == trade)?.Name ?? string.Empty,
                    };
                }),
            });
            if (string.IsNullOrEmpty(searchFilter))
            {
                return rules.ToList();
            }
            bool hasTerm(string name) => name.Contains(searchFilter, StringComparison.InvariantCultureIgnoreCase);

            rules = rules.Where(rule =>
                hasTerm(rule.Name) ||
                rule.JobTypes.Any(jobType => hasTerm(jobType.Name)) ||
                rule.Trades.Any(trade => hasTerm(trade.Name)) ||
                hasTerm(rule.SiteName) ||
                hasTerm(rule.CustomerName) ||
                hasTerm(rule.AssetClassName) ||
                rule.Forms.Any(form => hasTerm(form.Name))
            );
            return rules.ToList();
        }


        [HttpGet("SearchRule")]
        public async Task<ActionResult<SearchResponse<List<RuleResponse>>>> SearchRule(string? searchFilter, int? pageIndex, int? pageSize, string? customerId, string? assetClassId, string? tradeId, string? jobTypeId, string? siteId)
        {
            var customerIdsArr = ToIdsArray(customerId);
            var assetClassIdsArr = ToIdsArray(assetClassId);
            var siteIdsArr = ToIdsArray(siteId);
            var jobTypeIdsArr = ToIdsArray(jobTypeId).Select(t => t.GetValueOrDefault()).ToArray();
            var tradeIdsArr = ToGuidsArray(tradeId);

            var tenantId = _operationContext.Company.TenantId;
            var ruleResponse = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId &&
                (customerIdsArr.Length == 0 || customerIdsArr.Contains(rule.CustomerId)) &&
                (assetClassIdsArr.Length == 0 || assetClassIdsArr.Contains(rule.AssetClassId)) &&
                (siteIdsArr.Length == 0 || siteIdsArr.Contains(rule.SiteId))
            ).ToListAsync();
            ruleResponse = ruleResponse.Where(rule =>
                (jobTypeIdsArr.Length == 0 || jobTypeIdsArr.Any(jobTypeId => rule.JobTypeIds.Contains(jobTypeId))) &&
                (tradeIdsArr.Length == 0 || tradeIdsArr.Any(tradeId => rule.TradeGuids.Contains(tradeId)))
            ).ToList() ?? [];

            if (ruleResponse.Count == 0)
            {
                return new SearchResponse<List<RuleResponse>>()
                {
                    Data = [],
                    PageSize = pageSize.GetValueOrDefault(),
                    CurrentPage = pageIndex.GetValueOrDefault()
                };
            }

            var assetClassIds = ruleResponse.ConvertAll(a => a.AssetClassId.GetValueOrDefault());
            var customerIds = ruleResponse.ConvertAll(a => a.CustomerId.GetValueOrDefault());
            var siteIds = ruleResponse.ConvertAll(a => a.SiteId.GetValueOrDefault());
            var tradeGuids = ruleResponse.SelectMany(a => a.TradeGuids).ToList();
            var jobTypeIds = ruleResponse.SelectMany(a => a.JobTypeIds).ToList();

            var assetClasses = await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(null, assetClassIds, null, null, tenantId);
            var trades = await _internalApiClient.Tenancy_SmartForm_GetTradesAsync(null, tradeGuids, null, null, tenantId);
            var customers = await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, customerIds, null, null, tenantId);
            var sites = await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(null, siteIds, null, null, null, tenantId);
            var jobTypes = await _internalApiClient.Tenancy_SmartForm_GetJobTypesAsync(null, jobTypeIds, null, null, tenantId);

            var form_Ids = ruleResponse.SelectMany(rule => rule.Forms.Select(form => form.Id));

            var forms = await _context.Forms.Where(form => form_Ids.Contains(form.Id)).ToListAsync();

            var companyForms = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, 0, 0, _operationContext.Company.TenantId);

            var rules = ruleResponse.Select(rule => new RuleResponse()
            {
                Id = rule.Id,
                Name = rule.Name,
                CustomerId = rule.CustomerId,
                AssetClassId = rule.AssetClassId,
                AssetClassName = assetClasses?.Items?.FirstOrDefault(item => item?.Id == rule.AssetClassId)?.Name ?? string.Empty,
                CustomerName = customers?.Items.FirstOrDefault(item => item?.Id == rule.CustomerId)?.Name ?? string.Empty,
                Forms = forms.Where(form => form.RuleId == rule.Id).Select(form => new FormResponse()
                {
                    Id = form.Id,
                    FormId = form.FormId,
                    Name = companyForms?.FirstOrDefault(companyForm => companyForm.Id == form.FormId)?.Name ?? string.Empty,
                    IsRequiredOnAsset = form.IsRequiredOnAsset,
                    IsRequiredOnVisit = form.IsRequiredOnVisit,
                    ShowOns = form.ShowOns.ConvertAll(showOn => new ShowOnResponse() { Name = showOn.ToString(), Id = (int)showOn }),
                }).ToList(),
                SiteId = rule.SiteId,
                SiteName = sites?.Items.FirstOrDefault(item => item?.Id == rule.SiteId)?.Name ?? string.Empty,
                JobTypes = rule.JobTypeIds.ConvertAll(jobType =>
                {
                    return new IdNameResponse()
                    {
                        Id = jobType,
                        Name = jobTypes?.Items?.FirstOrDefault(item => item.Id == jobType)?.Name ?? string.Empty,
                    };
                }),
                Trades = rule.TradeGuids.ConvertAll(trade =>
                {
                    return new IdNameResponse()
                    {
                        UniqueId = trade,
                        Name = trades?.Items?.FirstOrDefault(item => item.UniqueId == trade)?.Name ?? string.Empty,
                    };
                }),
            });
            if (string.IsNullOrEmpty(searchFilter))
            {
                return new SearchResponse<List<RuleResponse>>()
                {
                    Data = rules.Paginate(pageIndex, pageSize),
                    CurrentPage = pageIndex.GetValueOrDefault(),
                    PageSize = pageSize.GetValueOrDefault(),
                    Total = rules.Count()
                };
            }
            bool hasTerm(string name) => name.Contains(searchFilter, StringComparison.InvariantCultureIgnoreCase);

            pageIndex = pageIndex.GetValueOrDefault() < 1 ? 1 : pageIndex;
            pageSize = pageSize.GetValueOrDefault() <= 0 ? 50 : pageSize;

            rules = rules.Where(rule =>
                hasTerm(rule.Name) ||
                rule.JobTypes.Any(jobType => hasTerm(jobType.Name)) ||
                rule.Trades.Any(trade => hasTerm(trade.Name)) ||
                hasTerm(rule.SiteName) ||
                hasTerm(rule.CustomerName) ||
                hasTerm(rule.AssetClassName) ||
                rule.Forms.Any(form => hasTerm(form.Name))
            );

            return new SearchResponse<List<RuleResponse>>()
            {
                Data = rules.Paginate(pageIndex, pageSize),
                CurrentPage = pageIndex.GetValueOrDefault(),
                PageSize = pageSize.GetValueOrDefault(),
                Total = rules.Count()
            };
        }

        private static int?[] ToIdsArray(string idArray)
        {
            if (string.IsNullOrWhiteSpace(idArray))
                return [];
            return idArray.Split(',').Select(x => int.TryParse(x, out int id) ? (int?)id : 0).Where(id => id > 0).ToArray() ?? [];
        }

        private static Guid[] ToGuidsArray(string guidArray)
        {
            if (string.IsNullOrWhiteSpace(guidArray))
                return [];
            return guidArray.Split(',').Select(x => Guid.TryParse(x, out Guid id) ? id : Guid.Empty).Where(id => id != Guid.Empty).ToArray() ?? [];
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<RuleResponse>> GetRule(int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == id).FirstOrDefaultAsync();

            if (rule == null)
            {
                return NotFound();
            }

            var forms = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == rule.Id).ToListAsync();
            var companyForms = (await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, 0, 0, _operationContext.Company.TenantId))
                .Select(form => new FormResponse
                {
                    Id = forms.Find(f => f.FormId == id)?.Id ?? 0,
                    FormId = form.Id,
                    Name = form.Name,
                    IsAsset = form.IsAsset,
                    IsVisit = form.IsVisit,
                    IsRequiredOnAsset = forms.Find(f => f.FormId == id)?.IsRequiredOnAsset ?? false,
                    IsRequiredOnVisit = forms.Find(f => f.FormId == id)?.IsRequiredOnVisit ?? false
                }).ToList();

            return new RuleResponse()
            {
                Id = rule.Id,
                AssetClassId = rule.AssetClassId,
                CustomerId = rule.CustomerId,
                Forms = companyForms,
                Name = rule.Name,
                SiteId = rule.SiteId
            };
        }

        [HttpPost]
        public async Task<ActionResult> PostRule([FromBody]RuleRequest rule)
        {
            var tenantId = _operationContext.Company.TenantId;
            var newRule = new Rule()
            {
                SiteId = rule.SiteId,
                Name = rule.Name,
                TradeGuids = rule.TradeGuids,
                CustomerId = rule.CustomerId,
                AssetClassId = rule.AssetClassId,
                JobTypeIds = rule.JobTypeIds,
                TenantId = tenantId
            };
            _context.Rules.Add(newRule);
            await _context.SaveChangesAsync();

            rule.Forms.ForEach(form =>
            {
                var newForm = new Form()
                {
                    RuleId = newRule.Id,
                    FormId = form.FormId,
                    IsRequiredOnAsset = form.IsRequiredOnAsset,
                    IsRequiredOnVisit = form.IsRequiredOnVisit,
                    ShowOns = form.ShowOns,
                    TenantId = tenantId
                };
                _context.Forms.Add(newForm);
            });
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetRule), new { id = newRule.Id }, newRule);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> PutRule(int id, [FromBody]RuleRequest rule)
        {
            if (id != rule.Id)
            {
                return BadRequest();
            }

            var tenantId = _operationContext.Company.TenantId;
            var ruleEntity = _context.Rules.FirstOrDefault(rule => rule.TenantId == tenantId && rule.Id == id);
            if (ruleEntity == null)
            {
                return NotFound();
            }

            ruleEntity.Name = rule.Name;
            ruleEntity.TradeGuids = rule.TradeGuids;
            ruleEntity.SiteId = rule.SiteId;
            ruleEntity.CustomerId = rule.CustomerId;
            ruleEntity.JobTypeIds = rule.JobTypeIds;
            ruleEntity.AssetClassId = rule.AssetClassId;

            _context.Entry(rule).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!await RuleExistsAsync(id))
                {
                    return NotFound();
                }
                else
                {
                    throw;
                }
            }

            return NoContent();
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteRule(int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == id).FirstOrDefaultAsync();
            if (rule == null)
            {
                return NotFound();
            }

            _context.Rules.Remove(rule);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private async Task<bool> RuleExistsAsync(int id)
        {
            return await _context.Rules.AnyAsync(e => e.TenantId == _operationContext.Company.TenantId && e.Id == id);
        }
    }
}