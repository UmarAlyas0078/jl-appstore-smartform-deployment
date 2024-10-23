using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AssetClassController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public AssetClassController(IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpGet]
        public async Task<ActionResult<SearchResponse<List<IdNameResponse>>>> GetAssetClassesAsync(string? searchFilter)
        {
            var response = await _internalApiClient.Tenancy_SmartForm_GetAssetClassesAsync(searchFilter, [], 0, 0, _operationContext.Company.TenantId);

            return response == null? new() : new SearchResponse<List<IdNameResponse>>()
            {
                Data = response.Items.Select(item => new IdNameResponse()
                {
                    Id = item.Id,
                    Name = item.Name,
                    UniqueId = item.UniqueId
                }).ToList()
            };
        }
    }
}
