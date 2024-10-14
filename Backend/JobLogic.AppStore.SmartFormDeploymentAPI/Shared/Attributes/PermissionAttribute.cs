using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Enums;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Filters;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Attributes
{
    public sealed class PermissionAttribute : Attribute, IAuthorizationFilter
    {
        private UserPermission[] AcceptedPermissions { get; }

        public PermissionAttribute(params UserPermission[] acceptedPermissions)
        {
            AcceptedPermissions = acceptedPermissions;
        }

        public void OnAuthorization(AuthorizationFilterContext context)
        {
            var companyInfo = context.HttpContext.RequestServices.GetService(typeof(IOperationContext)) as IOperationContext;

            if (companyInfo == null || !Contain(companyInfo.User.Permissions))
            {
                context.Result = new ForbidResult(AuthConstants.ErrorPermissionDenied);
            }
        }

        private bool Contain(IEnumerable<UserPermission> grantedPermissions)
        {
            if (AcceptedPermissions.IsNullOrEmpty())
                return true;

            if (grantedPermissions.IsNullOrEmpty())
                return false;

            return grantedPermissions.Any(x => AcceptedPermissions.Contains(x));
        }
    }
}
