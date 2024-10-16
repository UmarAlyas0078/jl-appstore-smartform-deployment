namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants
{
    public static class AuthConstants
    {
        #region Infras

        public const string ISScope = "scope";
        public const string ISGrantType = "grant_type";
        public const string ISClientID = "client_id";
        public const string ISClientSecret = "client_secret";
        public const string ISTokenEndpoint = "/connect/token";
        public const string ISResourceEndpoint = "/resources";
        public const string BearerPrefix = "Bearer ";
        public const string TenantIDHeaderKey = "x-jl-tenant-id";
        public const string AppTokenHeaderKey = "Authorization-App";

        #endregion

        #region Errors

        public const string ErrorNoAuthHeader = "Authorization header not found.";
        public const string ErrorAuthFailed = "Unauthorized Access. {0}";
        public const string ErrorFailedToGetToken = "Failed to get access token from identity authority.";
        public const string ErrorWhileGetToken = "Error occured while trying to get access token from identity authority {0}. {1}";
        public const string ErrorPermissionDenied = "You do not have permission to perform this action.";
        public const string ErrorTenantNotFound = "Tenant not found.";

        #endregion
    }
}
