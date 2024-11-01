using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using Microsoft.EntityFrameworkCore;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Services
{
    public interface IRuleService
    {
        public Task<RuleResponse> GetRuleById(int id);
        public Task<SearchResponse<List<RuleResponse>>> SearchRule(string? searchFilter, int? pageIndex, int? pageSize, string? customerId, string? assetClassId, string? tradeId, string? jobTypeId, string? siteId);
        public Task<Rule> AddRule(RuleRequest rule);
        public Task<string> DeleteRule(int id);
        public Task<RuleResponse> GetRule(int id);
        public Task<Rule> UpdateRule(int id, RuleRequest rule);
    }

    public class RuleService : IRuleService
    {
        private readonly AppDbContext _context;
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public RuleService(AppDbContext context, IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _context = context;
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
            _context = context;
        }

        public async Task<RuleResponse> GetRuleById(int ruleId)
        {
            var tenantId = _operationContext.Company.TenantId;
            var ruleResponse = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId && rule.Id == ruleId).ToListAsync();

            if (ruleResponse.Count == 0)
            {
                return new RuleResponse();
            }

            var assetClassIds = ruleResponse.SelectMany(a => a.AssetClassIds).Distinct().ToList();
            var customerIds = ruleResponse.Select(a => a.CustomerId.GetValueOrDefault()).Distinct().ToList();
            var siteIds = ruleResponse.Select(a => a.SiteId.GetValueOrDefault()).Distinct().ToList();
            var tradeGuids = ruleResponse.SelectMany(a => a.TradeGuids).Distinct().ToList();
            var jobTypeIds = ruleResponse.SelectMany(a => a.JobTypeIds).Distinct().ToList();

            var assetClasses = assetClassIds.IsNullOrEmpty()? null: (await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(null, assetClassIds, null, null, tenantId));
            var trades = tradeGuids.IsNullOrEmpty()? null : (await _internalApiClient.Tenancy_SmartForm_GetTradesAsync(null, tradeGuids, null, null, tenantId));
            var customers = customerIds.IsNullOrEmpty()? null : (await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, customerIds, null, null, tenantId));
            var sites = siteIds.IsNullOrEmpty()? null: (await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(null, siteIds, null, null, null, tenantId));
            var jobTypes = jobTypeIds.IsNullOrEmpty()? null : (await _internalApiClient.Tenancy_SmartForm_GetJobTypesAsync(null, jobTypeIds, null, null, tenantId));

            var form_Ids = ruleResponse.SelectMany(rule => rule.Forms.Select(form => form.Id)).ToArray();
            var forms = !form_Ids.IsNullOrEmpty()? (await _context.Forms.Where(form => form_Ids.Contains(form.Id)).ToListAsync()) : [];
            
            var companyForms = forms.IsNullOrEmpty()? []: (await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, null, 0, 0, _operationContext.Company.TenantId));

            var rules = ruleResponse.Select(rule => new RuleResponse()
            {
                Id = rule.Id,
                Name = rule.Name,
                CustomerId = rule.CustomerId,
                CustomerName = customers?.Items.FirstOrDefault(item => item?.Id == rule.CustomerId)?.Name ?? string.Empty,
                AssetClasses = rule.AssetClassIds.ConvertAll(assetClassId =>
                {
                    return new IdNameResponse()
                    {
                        Id = assetClassId,
                        Name = assetClasses?.Items?.FirstOrDefault(item => item.Id == assetClassId)?.Name ?? string.Empty,
                    };
                }),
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
            })?.ToList() ?? [];

            return rules.FirstOrDefault();
        }


        public async Task<SearchResponse<List<RuleResponse>>> SearchRule(string? searchFilter, int? pageIndex, int? pageSize, string? customerId, string? assetClassId, string? tradeId, string? jobTypeId, string? siteId)
        {
            var customerIdsArr = ToIdsArray(customerId);
            var assetClassIdsArr = ToIdsArray(assetClassId).Select(t => t.GetValueOrDefault()).ToArray();
            var siteIdsArr = ToIdsArray(siteId);
            var jobTypeIdsArr = ToIdsArray(jobTypeId).Select(t => t.GetValueOrDefault()).ToArray();
            var tradeIdsArr = ToGuidsArray(tradeId);

            var tenantId = _operationContext.Company.TenantId;
            var ruleResponse = await _context.Rules.Include(rule => rule.Forms).Where(rule => rule.TenantId == tenantId &&
                (customerIdsArr.Length == 0 || customerIdsArr.Contains(rule.CustomerId)) &&
                (siteIdsArr.Length == 0 || siteIdsArr.Contains(rule.SiteId))
            ).ToListAsync();
            ruleResponse = ruleResponse.Where(rule =>
                (jobTypeIdsArr.Length == 0 || jobTypeIdsArr.Any(jobTypeId => rule.JobTypeIds.Contains(jobTypeId))) &&
                (tradeIdsArr.Length == 0 || tradeIdsArr.Any(tradeId => rule.TradeGuids.Contains(tradeId))) &&
                (assetClassIdsArr.Length == 0 || assetClassIdsArr.Any(assetClassId => rule.AssetClassIds.Contains(assetClassId)))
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

            var assetClassIds = ruleResponse.SelectMany(a => a.AssetClassIds).Distinct().ToList();
            var customerIds = ruleResponse.Select(a => a.CustomerId.GetValueOrDefault()).Distinct().ToList();
            var siteIds = ruleResponse.Select(a => a.SiteId.GetValueOrDefault()).Distinct().ToList();
            var tradeGuids = ruleResponse.SelectMany(a => a.TradeGuids).Distinct().ToList();
            var jobTypeIds = ruleResponse.SelectMany(a => a.JobTypeIds).Distinct().ToList();

            var assetClasses = assetClassIds.IsNullOrEmpty() ? null : (await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(null, assetClassIds, null, null, tenantId));
            var trades = tradeGuids.IsNullOrEmpty() ? null : (await _internalApiClient.Tenancy_SmartForm_GetTradesAsync(null, tradeGuids, null, null, tenantId));
            var customers = customerIds.IsNullOrEmpty() ? null : (await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, customerIds, null, null, tenantId));
            var sites = siteIds.IsNullOrEmpty() ? null : (await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(null, siteIds, null, null, null, tenantId));
            var jobTypes = jobTypeIds.IsNullOrEmpty() ? null : (await _internalApiClient.Tenancy_SmartForm_GetJobTypesAsync(null, jobTypeIds, null, null, tenantId));

            var form_Ids = ruleResponse.SelectMany(rule => rule.Forms.Select(form => form.Id)).ToArray();

            var forms = !form_Ids.IsNullOrEmpty() ? (await _context.Forms.Where(form => form_Ids.Contains(form.Id)).ToListAsync()) : [];

            var companyForms = await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, null, 0, 0, _operationContext.Company.TenantId);

            var rules = ruleResponse.Select(rule => new RuleResponse()
            {
                Id = rule.Id,
                Name = rule.Name,
                CustomerId = rule.CustomerId,
                CustomerName = customers?.Items.FirstOrDefault(item => item?.Id == rule.CustomerId)?.Name ?? string.Empty,
                AssetClasses = rule.AssetClassIds.ConvertAll(assetClassId =>
                {
                    return new IdNameResponse()
                    {
                        Id = assetClassId,
                        Name = assetClasses?.Items?.FirstOrDefault(item => item.Id == assetClassId)?.Name ?? string.Empty,
                    };
                }),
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
            })?.ToList() ?? [];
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
                rule.AssetClasses.Any(assetClass => hasTerm(assetClass.Name)) ||
                rule.Forms.Any(form => hasTerm(form.Name))
            ).ToList();

            return new SearchResponse<List<RuleResponse>>()
            {
                Data = rules.Paginate(pageIndex, pageSize),
                CurrentPage = pageIndex.GetValueOrDefault(),
                PageSize = pageSize.GetValueOrDefault(),
                Total = rules.Count()
            };
        }

        public async Task<RuleResponse> GetRule(int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == id).FirstOrDefaultAsync();

            if (rule == null)
            {
                return null!;
            }

            var forms = await _context.Forms.Where(form => form.TenantId == tenantId && form.RuleId == rule.Id).ToListAsync();
            var companyForms = !forms.IsNullOrEmpty()? (await _internalApiClient.Tenancy_SmartForm_GetFormsAsync(null, null, 0, 0, _operationContext.Company.TenantId))
                .Select(form => new FormResponse
                {
                    Id = forms.Find(f => f.FormId == id)?.Id ?? 0,
                    FormId = form.Id,
                    Name = form.Name,
                    IsAsset = form.IsAsset,
                    IsVisit = form.IsVisit,
                    IsRequiredOnAsset = forms.Find(f => f.FormId == id)?.IsRequiredOnAsset ?? false,
                    IsRequiredOnVisit = forms.Find(f => f.FormId == id)?.IsRequiredOnVisit ?? false
                }).ToList() : [];

            return new RuleResponse()
            {
                Id = rule.Id,
                //AssetClasses = rule.AssetClassIds,
                CustomerId = rule.CustomerId,
                Forms = companyForms,
                Name = rule.Name,
                SiteId = rule.SiteId
            };
        }

        public async Task<Rule> AddRule(RuleRequest rule)
        {
            var tenantId = _operationContext.Company.TenantId;
            var newRule = new Rule()
            {
                SiteId = rule.SiteId,
                Name = rule.Name,
                TradeGuids = rule.TradeGuids,
                CustomerId = rule.CustomerId,
                AssetClassIds = rule.AssetClassIds,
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

            return newRule;
        }

        public async Task<Rule> UpdateRule(int id, RuleRequest ruleRequest)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rule = await _context.Rules.FirstOrDefaultAsync(r => r.TenantId == tenantId && r.Id == id);
            if (rule == null)
            {
                return null;
            }

            rule.Name = ruleRequest.Name;
            rule.TradeGuids = ruleRequest.TradeGuids;
            rule.SiteId = ruleRequest.SiteId;
            rule.CustomerId = ruleRequest.CustomerId;
            rule.JobTypeIds = ruleRequest.JobTypeIds;
            rule.AssetClassIds = ruleRequest.AssetClassIds;

            _context.Entry(rule).State = EntityState.Modified;

            var fs = await _context.Forms.Where(f => f.TenantId == tenantId && f.RuleId == id && !f.IsDeleted).ToListAsync();

            ruleRequest.Forms.ForEach(fr =>
            {
                var form = fs.Find(f => f.FormId == fr.FormId);
                if (form != null)
                {
                    form.ShowOns = fr.ShowOns;
                    form.IsRequiredOnVisit = fr.IsRequiredOnVisit;
                    form.IsRequiredOnAsset = fr.IsRequiredOnAsset;
                }
                else {
                    form = new Form()
                    {
                        FormId = fr.FormId,
                        RuleId = ruleRequest.Id,
                        ShowOns = fr.ShowOns,
                        IsRequiredOnVisit = fr.IsRequiredOnVisit,
                        IsRequiredOnAsset = fr.IsRequiredOnAsset,
                        TenantId = tenantId
                    };
                    _context.Forms.Add(form);
                }
            });
            var formIds = ruleRequest.Forms.Select(f => f.FormId).ToArray();

            var deletingForms = await _context.Forms.Where(f => f.TenantId == tenantId && f.RuleId == id && !formIds.Contains(f.FormId)).ToListAsync();
            deletingForms.ForEach(f =>
            {
                _context.Forms.Remove(f);
            });

            await _context.SaveChangesAsync();
            return rule;
        }

        public async Task<string> DeleteRule(int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var rule = await _context.Rules.Where(rule => rule.TenantId == tenantId && rule.Id == id).FirstOrDefaultAsync();
            if (rule == null)
            {
                return "Cannot find rule to delete";
            }

            _context.Rules.Remove(rule);
            await _context.SaveChangesAsync();

            return null!;
        }

        private async Task<bool> RuleExistsAsync(int id)
        {
            return await _context.Rules.AnyAsync(e => e.TenantId == _operationContext.Company.TenantId && e.Id == id);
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
    }
}
