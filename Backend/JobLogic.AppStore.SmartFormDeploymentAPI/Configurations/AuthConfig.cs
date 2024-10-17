using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Attributes;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class AuthConfig
    {
        public static void AddAuth(
            this IServiceCollection services,
            IConfiguration configuration,
            IWebHostEnvironment environment)
        {
            var baseUrl = configuration.Get<AppSettings>()
                .IdentityServerSettings
                .BaseUrl;

            services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
                .AddJwtBearer(JwtBearerDefaults.AuthenticationScheme, options =>
                {
                    options.Authority = baseUrl;
                    options.Audience = $"{baseUrl}{AuthConstants.ISResourceEndpoint}";
                    options.RequireHttpsMetadata = !environment.IsDevelopment();
                    options.Events = GetJwtBearerEvent();

                    options.TokenValidationParameters = new TokenValidationParameters
                    {
                        ValidateIssuer = true,
                        ValidateAudience = true,
                        ValidateIssuerSigningKey = true,
                        ValidateLifetime = true,
                        ValidIssuers = [baseUrl],
                        ValidAudiences = [$"{baseUrl}{AuthConstants.ISResourceEndpoint}"],
                    };
                });
        }

        private static Func<JwtBearerEvents> GetJwtBearerEvent = () => new JwtBearerEvents
        {
            OnTokenValidated = async context => VerifyTenantHeaderKey(context)
        };

        private static void VerifyTenantHeaderKey(TokenValidatedContext context)
        {
            if (context.Principal == null)
                return;

            if (context.HttpContext.HasAttribute<IgnoreTenantVerificationAttribute>())
                return;

            if (!context.Request.Headers.TryGetValue(AuthConstants.TenantIDHeaderKey, out var tenantId) ||
                string.IsNullOrWhiteSpace(tenantId))
            {
                context.Fail(StringUtils.FormatMessage(
                    AuthConstants.ErrorAuthFailed,
                    AuthConstants.ErrorTenantNotFound));
                return;
            }
        }
    }
}
