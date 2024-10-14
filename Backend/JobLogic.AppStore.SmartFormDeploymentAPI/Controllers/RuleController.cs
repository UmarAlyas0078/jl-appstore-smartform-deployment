using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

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
        public async Task<ActionResult<IEnumerable<RuleResponse>>> GetRules()
        {
            var tenantId = _operationContext.Company.TenantId;
            var ruleResponse = await _context.Rules.Where(rule => rule.TenantId == tenantId).ToListAsync();

            var assetClassIds = ruleResponse.Select(a => a.AssetClassId.GetValueOrDefault());
            var customerIds = ruleResponse.Select(a => a.CustomerId.GetValueOrDefault());
            var siteIds = ruleResponse.Select(a => a.SiteId.GetValueOrDefault()).ToList();
            var tradeIds = ruleResponse.SelectMany(a => a.TradeIds).ToList();
            var jobTypeIds = ruleResponse.SelectMany(a => a.JobTypeIds).ToList();

            var assetClasses = await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(null, assetClassIds, null, null, tenantId);
            var trades = await _internalApiClient.Tenancy_SmartForm_GetTradesAsync(null, tradeIds, null, null, tenantId);
            var customers = await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, customerIds, null, null, tenantId);
            var sites = await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(null, siteIds, null, null, null, tenantId);
            var jobTypes = await _internalApiClient.Tenancy_SmartForm_GetJobTypesAsync(null, jobTypeIds, null, null, tenantId);

            return ruleResponse.ConvertAll(rule => new RuleResponse()
            {
                Id = rule.Id,
                Name = rule.Name,
                CustomerId = rule.CustomerId,
                AssetClassId = rule.AssetClassId,
                AssetClassName = assetClasses?.Items?.FirstOrDefault(i => i?.UniqueId == rule.AssetClassId)?.Name ?? string.Empty,
                CustomerName = customers?.Items.FirstOrDefault(item => item?.Id == rule.CustomerId)?.Name ?? string.Empty,
                //Forms =
                SiteId = rule.SiteId,
                SiteName = sites?.Items.FirstOrDefault(item => item?.Id == rule.SiteId)?.Name ?? string.Empty,
                JobTypes = rule.JobTypeIds.Select(jobType =>
                {
                    return new IdNameResponse()
                    {
                        UniqueId = jobType,
                        Name = jobTypes?.Items?.FirstOrDefault(item => item.UniqueId == jobType)?.Name ?? string.Empty,
                    };
                }).ToList(),
                Trades = rule.TradeIds.Select(trade =>
                {
                    return new IdNameResponse()
                    {
                        UniqueId = trade,
                        Name = trades?.Items?.FirstOrDefault(item => item.UniqueId == trade)?.Name ?? string.Empty,
                    };
                }).ToList(),
            });
        }

        // GET: api/SmartFormDeploymentRule/id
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
                SiteId = rule.SiteId,
                //TradeIds = rule.TradeIds
            };
        }

        // POST: api/SmartFormDeploymentRule
        [HttpPost]
        public async Task<ActionResult> PostRule([FromBody]RuleRequest rule)
        {
            var tenantId = _operationContext.Company.TenantId;
            var newRule = new Rule()
            {
                SiteId = rule.SiteId,
                Name = rule.Name,
                TradeIds = rule.TradeIds,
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
                    //IsAsset = 
                    TenantId = tenantId
                };
                _context.Forms.Add(newForm);
            });
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetRule), new { id = newRule.Id }, newRule);
        }

        // PUT: api/SmartFormDeploymentRule/5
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
            ruleEntity.TradeIds = rule.TradeIds;
            ruleEntity.SiteId = rule.SiteId;
            ruleEntity.CustomerId = rule.CustomerId;
            ruleEntity.JobTypeIds = rule.JobTypeIds;
            ruleEntity.AssetClassId = rule.AssetClassId;
            //FormIds ??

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

        // DELETE: api/SmartFormDeploymentRule/5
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