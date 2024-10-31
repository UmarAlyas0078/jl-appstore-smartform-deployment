using Azure;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI
{
    [Route("api/[controller]")]
    [ApiController]
    public class CustomerController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;

        public CustomerController(IProxyClientFactory proxyClientFactory, IOperationContext operationContext)
        {
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpGet]
        public async Task<ActionResult<SearchResponse<List<IdNameResponse>>>> GetCustomersAsync(string? searchFilter, int pageIndex, int pageSize)
        {
            var response = await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(searchFilter, null, pageIndex, pageSize, _operationContext.Company.TenantId);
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

        [HttpGet("{id}")]
        public async Task<ActionResult<IdNameResponse>> GetCustomerAsync(int id)
        {
            var tenantId = _operationContext.Company.TenantId;
            var response = await _internalApiClient.Tenancy_SmartForm_GetCustomersAsync(null, [id], null, null, tenantId);
            if (response?.Items.IsNullOrEmpty() != false)
                return Ok(new IdNameResponse());
            var item = response.Items.FirstOrDefault();
            return Ok(new IdNameResponse()
            {
                Id = item.Id,
                Name = item.Name,
                UniqueId = item.UniqueId
            });
        }
    }
}
