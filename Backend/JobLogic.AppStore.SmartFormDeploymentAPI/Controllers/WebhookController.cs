using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using JobLogic.AppStore.SmartFormDeploymentAPI.Services;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [ApiExplorerSettings(IgnoreApi = true)]
    public class WebhookController : ControllerBase
    {
        private readonly IFormHandleService _formService;
        private readonly ILogger<WebhookController> _logger;

        public WebhookController(ILogger<WebhookController> logger, IFormHandleService formService)
        {
            _formService = formService;
            _logger = logger;
        }

        [HttpPost("JobCreated")]
        public async Task<IActionResult> JobCreatedHandle([FromBody] JobCreatedEvent evt)
        {
            if (evt != null)
            {
                try
                {
                    await _formService.HandleJobChanged(evt.JobUniqueId, evt.TenantId);
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error when handling event");
                    return StatusCode(StatusCodes.Status500InternalServerError, "Cannot handle job created event.");
                }
            }
            return Ok();
        }

        [HttpPost("JobUpdated")]
        public async Task<IActionResult> JobUpdatedHandle([FromBody] JobUpdatedEvent evt)
        {
            if (evt != null)
            {
                try
                {
                    await _formService.HandleJobChanged(evt.UniqueId, evt.TenantId);
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error when handling event");
                    return StatusCode(StatusCodes.Status500InternalServerError, "Cannot handle job updated event.");
                }
            }
            return Ok();
        }

        [HttpPost("JobAssetAssigned")]
        public async Task<IActionResult> JobAssetAssignedHandle([FromBody] JobAssetChangedEvent evt)
        {
            if (evt != null)
            {
                try
                {
                    await _formService.HandleJobChanged(evt.JobUniqueId, evt.TenantId);
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error when handling event");
                    return StatusCode(StatusCodes.Status500InternalServerError, "Cannot handle job asset assigned event.");
                }
            }
            return Ok();
        }

        [HttpPost("FormUndeployed")]
        public async Task<IActionResult> FormUndeployedHandle([FromBody] FormUndeployedEvent evt)
        {
            if (evt != null)
            {
                try
                {
                    await _formService.HandleFormUndeployed(evt.FormUniqueIds, evt.TenantId);
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error when handling event");
                    return StatusCode(StatusCodes.Status500InternalServerError, "Cannot handle form undeployed event.");
                }
            }
            return new OkResult();
        }
    }
}
