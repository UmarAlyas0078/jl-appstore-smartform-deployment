using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Attributes;
using Microsoft.AspNetCore.Mvc;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class UserController : ControllerBase
    {
        private readonly InternalApiClient _internalApiClient;

        public UserController(IProxyClientFactory proxyClientFactory)
        {
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        [HttpGet]
        [IgnoreTenantVerification]
        public async Task<ActionResult> GetAsync(string email)
        {
            var response = await _internalApiClient.Tenantless_WebUser_GetJLWebUserAsync(email, null, null, true, JLWebUserSearchBy.EMAIL_ADDRESS, null, true, "uk");
            return Ok(new
            {
                Data = response.Data.Select(user => new
                {
                    user.EmailAddress,
                    user.Name,
                    user.TenantId,
                    user.Active,
                    user.Country,
                    user.CountryCode
                }).ToList()
            });
        }

    }
}
