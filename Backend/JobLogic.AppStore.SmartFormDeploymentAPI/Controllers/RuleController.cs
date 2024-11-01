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
        private readonly ILogger<WebhookController> _logger;

        public RuleController(IRuleService ruleService, ILogger<WebhookController> logger)
        {
            _ruleService = ruleService;
            _logger = logger;
        }

        [HttpGet("SearchRule")]
        public async Task<ActionResult<SearchResponse<List<RuleResponse>>>> SearchRule(
            int? pageIndex = null,
            int? pageSize = null,
            string? searchFilter = null,
            string? customerId = null,
            string? assetClassId = null,
            string? tradeId = null,
            string? jobTypeId = null,
            string? siteId = null)
        {
            try
            {
                var rules = await _ruleService.SearchRule(searchFilter, pageIndex, pageSize, customerId, assetClassId, tradeId, jobTypeId, siteId);
                return Ok(rules);
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Cannot search rules");
                return StatusCode(StatusCodes.Status500InternalServerError);
            }
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<RuleResponse>> GetRule(int id)
        {
            var rule = await _ruleService.GetRule(id);
            return Ok(rule);
        }

        [HttpPost]
        public async Task<ActionResult<SearchResponse<List<RuleResponse>>>> AddRule([FromBody]RuleRequest rule)
        {
            var newRule = await _ruleService.AddRule(rule);
            return Ok(await _ruleService.GetRuleById(newRule.Id));
        }

        [HttpPut("{id}")]
        public async Task<ActionResult<SearchResponse<List<RuleResponse>>>> PutRule(int id, [FromBody]RuleRequest rule)
        {
            if (id != rule.Id)
            {
                return BadRequest();
            }

            var updatedRule = await _ruleService.UpdateRule(id, rule);
            if (updatedRule == null)
            {
                return BadRequest("Not found rule to update");
            }
            return Ok(await _ruleService.GetRuleById(updatedRule.Id));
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