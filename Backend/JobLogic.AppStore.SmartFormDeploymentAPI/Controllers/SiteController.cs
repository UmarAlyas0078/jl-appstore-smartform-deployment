using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI
{
    [Route("api/[controller]")]
    [ApiController]
    public class SiteController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public SiteController(IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpGet]
        public async Task<ActionResult<List<IdNameResponse>>> GetSitesAsync(string? searchFilter, string? customerId)
        {
            var response = await _internalApiClient.Tenancy_SmartForm_GetSitesAsync(searchFilter, null, 0, 0, customerId, _operationContext.Company.TenantId);
            if (response == null) return Ok(new SearchResponse<List<IdNameResponse>>());

            return Ok(new SearchResponse<List<IdNameResponse>>()
            {
                Data = response.Items.Select(item => new IdNameResponse()
                {
                    Id = item.Id,
                    Name = item.Name,
                    UniqueId = item.UniqueId
                }).ToList()
            });
        }
    }
}
