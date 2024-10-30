using Joblogic.AppStore.SmartFormDeploymentAPI.Services;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Attributes;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class CompanyController : ControllerBase
    {
        private readonly ICompanyService _companyService;

        public CompanyController(ICompanyService companyService)
        {
            _companyService = companyService;
        }

        [HttpGet("user-tenants")]
        [IgnoreTenantVerification]
        public async Task<ActionResult> GetUserTenantsAsync()
        {
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);

            if (string.IsNullOrWhiteSpace(userId))
                return Unauthorized();

            var response = await _companyService.GetTenantsByIdentityUserAsync(userId);

            return Ok(response);
        }
    }
}
