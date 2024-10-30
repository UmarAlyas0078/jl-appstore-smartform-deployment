using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using JobLogic.AppStore.SmartFormDeploymentAPI.Services;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class RuleController : ControllerBase
    {
        private readonly IRuleService _ruleService;

        public RuleController(IRuleService ruleService)
        {
            _ruleService = ruleService;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<RuleResponse>>> GetRules(string? searchFilter)
        {
            var rules = await _ruleService.GetRules(searchFilter);
            return Ok(rules);
        }

        [HttpGet("SearchRule")]
        public async Task<ActionResult<SearchResponse<List<RuleResponse>>>> SearchRule(string? searchFilter = null, int? pageIndex = null, int? pageSize = null, string? customerId = null, string? assetClassId = null, string? tradeId = null, string? jobTypeId = null, string? siteId = null)
        {
            var rules = await _ruleService.SearchRule(searchFilter, pageIndex, pageSize, customerId, assetClassId, tradeId, jobTypeId, siteId);
            return Ok(rules);
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<RuleResponse>> GetRule(int id)
        {
            var rule = await _ruleService.GetRule(id);
            return Ok(rule);
        }

        [HttpPost]
        public async Task<ActionResult> AddRule([FromBody]RuleRequest rule)
        {
            var newRule = await _ruleService.AddRule(rule);
            return CreatedAtAction(nameof(GetRule), new { id = newRule.Id }, newRule);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> PutRule(int id, [FromBody]RuleRequest rule)
        {
            if (id != rule.Id)
            {
                return BadRequest();
            }

            await _ruleService.UpdateRule(id, rule);
            return Ok();
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteRule(int id)
        {
            var message = await _ruleService.DeleteRule(id);
            return Ok(new {
                Data = new { IsDeleted = string.IsNullOrEmpty(message) },
                Error = message
            });
        }
    }
}