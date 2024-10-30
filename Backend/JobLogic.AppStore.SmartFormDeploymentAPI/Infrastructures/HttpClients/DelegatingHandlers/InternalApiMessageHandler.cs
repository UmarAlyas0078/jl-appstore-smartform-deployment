using IdentityModel.Client;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models.Auths;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.Extensions.Options;
using Microsoft.Extensions.Primitives;
using Microsoft.Net.Http.Headers;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients.DelegatingHandlers
{
    public class InternalApiMessageHandler : DelegatingHandler
    {
        private readonly ClientCredentials _clientCredentials;
        private readonly IHttpContextAccessor _httpContextAccessor;
        private readonly IIdentityServerClient _identityServerClient;

        public InternalApiMessageHandler(
            IOptionsMonitor<AppSettings> appSettings,
            IHttpContextAccessor httpContextAccessor,
            IIdentityServerClient identityServerClient)
        {
            _clientCredentials = GetClientCredentials(appSettings.CurrentValue);
            _httpContextAccessor = httpContextAccessor;
            _identityServerClient = identityServerClient;
        }

        protected override async Task<HttpResponseMessage> SendAsync(
            HttpRequestMessage request,
            CancellationToken cancellationToken)
        {
            AddAuthorizationHeader(request);

            await AddAppTokenHeaderAsync(request);

            return await base.SendAsync(request, cancellationToken);
        }

        private void AddAuthorizationHeader(HttpRequestMessage request)
        {
            var httpContext = _httpContextAccessor.HttpContext;

            if (httpContext != null && httpContext.Request.Headers
                .TryGetValue(HeaderNames.Authorization, out var token))
            {
                if (!string.IsNullOrEmpty(token))
                {
                    request.SetBearerToken(GetTokenString(token));
                }
            }
        }

        private async Task AddAppTokenHeaderAsync(HttpRequestMessage request)
        {
            //temporary remove authorization
            request.Headers.Remove(AuthConstants.AppTokenHeaderKey);
            request.Headers.Remove("Authorization");

            //var tokenResponse = await _identityServerClient.GetTokenAsync(_clientCredentials);
            //request.Headers.Remove(AuthConstants.AppTokenHeaderKey);
            //request.Headers.Add(AuthConstants.AppTokenHeaderKey, tokenResponse.AccessToken);
        }

        private static string GetTokenString(StringValues token)
            => token.ToString().Replace(AuthConstants.BearerPrefix, string.Empty);

        private static ClientCredentials GetClientCredentials(AppSettings settings)
            => new()
            {
                GrantType = settings.IdentityServerSettings.GrantType,
                ClientId = settings.IdentityServerSettings.ClientId,
                ClientSecret = settings.IdentityServerSettings.ClientSecret,
                Scopes = settings.IdentityServerSettings.Scope
            };
    }
}
