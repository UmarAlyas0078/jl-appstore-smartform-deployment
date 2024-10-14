using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models.JL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Enums;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Services
{
    public interface ICompanyService
    {
        Task<UserInfo> GetUserInfoAsync(string identityUserId, Guid tenantId);
        Task<CompanyInfo> GetCompanyInfoAsync(string identityUserId, Guid tenantId);
        Task<List<TenantInfo>> GetTenantsByIdentityUserAsync(string identityUserId);
    }

    public class CompanyService : ICompanyService
    {
        private readonly InternalApiClient _internalApiClient;
        private readonly IOperationContext _operationContext;
        private const string _region = "uk";

        public CompanyService(
            IProxyClientFactory proxyClientFactory,
            IOperationContext operationContext)
        {
            _operationContext = operationContext;
            _internalApiClient = proxyClientFactory.CreateClient<InternalApiClient>();
        }

        public async Task<UserInfo> GetUserInfoAsync(string identityUserId, Guid tenantId)
        {
            var userSecurityInfo = await _internalApiClient.Tenancy_WebUser_GetProductLineWebLoginDetailAsync(identityUserId, tenantId);

            var userDetailInfo = await _internalApiClient.Tenantless_WebUser_GetUserInfoAsync(_region, new GetLoginTokenInfoRequest
            {
                TenantId = tenantId,
                UserId = int.Parse(userSecurityInfo.JoblogicId)
            });

            return new UserInfo
            {
                EmailAddress = userSecurityInfo.EmailAddress,
                UserGuidId = userSecurityInfo.UserGuidId,
                UserId = userSecurityInfo.UserId,
                JoblogicId = int.Parse(userSecurityInfo.JoblogicId),
                SecurityStamp = userSecurityInfo.SecurityStamp,
                Permissions = userDetailInfo.User.Permissions
                .Where(x => Enum.IsDefined(typeof(UserPermission), x))
                .Select(x => (UserPermission)x)
                .ToList(),
            };
        }

        public async Task<CompanyInfo> GetCompanyInfoAsync(string identityUserId, Guid tenantId)
        {
            var response = await _internalApiClient.Tenantless_Company_GetCompanyListByUserIdentityIdAsync(identityUserId, _region);

            var companyInfo = response.FirstOrDefault(x => x.TenantId == tenantId);

            return companyInfo == null
                ? throw new Exception(AppConstants.ErrorCompanyNotFound)
                : new CompanyInfo
            {
                TenantId = companyInfo.TenantId,
                Id = companyInfo.Id,
                Name = companyInfo.Name,
                Aliases = companyInfo.Aliases,
                Address1 = companyInfo.Address1,
                Address2 = companyInfo.Address2,
                Address3 = companyInfo.Address3,
                Address4 = companyInfo.Address4,
                Postcode = companyInfo.Postcode,
                MainTelephone = companyInfo.MainTelephone,
                Email = companyInfo.Email,
                Website = companyInfo.Website,
                Logo = companyInfo.Logo,
                Currency = companyInfo.Currency,
                Country = companyInfo.Country,
                CountryCode = companyInfo.CountryCode
            };
        }

        public async Task<List<TenantInfo>> GetTenantsByIdentityUserAsync(string identityUserId)
        {
            var response = await _internalApiClient.Tenantless_Company_GetWebUserDetailByIdentityIdAsync(identityUserId, _region);

            return response.Select(x => x.ToAppModel()).ToList();
        }
    }
}
