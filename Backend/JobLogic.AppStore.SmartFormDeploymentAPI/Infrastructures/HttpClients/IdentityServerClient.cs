using System.Net;
using Microsoft.Extensions.Caching.Memory;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models.Auths;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Auths;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients
{
    public interface IIdentityServerClient
    {
        public Task<TokenInfo> GetTokenAsync(ClientCredentials credentials);
    }

    public class IdentityServerClient : IIdentityServerClient
    {
        private readonly HttpClient _httpClient;
        private readonly IMemoryCache _memoryCache;

        private const double _bufferFactor = 0.5;

        public IdentityServerClient(
            HttpClient httpClient,
            IMemoryCache memoryCache)
        {
            _memoryCache = memoryCache;
            _httpClient = EnsureBaseAddressConfigured(httpClient);
        }

        public async Task<TokenInfo> GetTokenAsync(ClientCredentials credentials)
        {
            if (credentials == null)
                throw new ArgumentNullException(nameof(credentials));

            credentials.ThrowIfInvalid();

            var cacheKey = GetCacheKey(credentials);

            if (_memoryCache.TryGetCacheItem<TokenInfo>(cacheKey, out var cachedToken))
                return cachedToken;

            var token = await AcquireTokenAsync(credentials);

            CacheToken(cacheKey, token);

            return token;
        }

        private async Task<TokenInfo> AcquireTokenAsync(ClientCredentials credentials)
        {
            var request = CreateTokenRequest(credentials);

            var response = await _httpClient.SendAsync(request);

            if (!response.IsSuccessStatusCode)
                throw new HttpRequestException(await GetErrorMessageAsync(response));

            var token = await response.DeserializeAsync<TokenInfo>();

            if (string.IsNullOrWhiteSpace(token?.AccessToken))
                throw new Exception(AuthConstants.ErrorFailedToGetToken);

            return token;
        }

        private HttpRequestMessage CreateTokenRequest(ClientCredentials credentials)
        {
            return new HttpRequestMessage(HttpMethod.Post, AuthConstants.ISTokenEndpoint)
            {
                Content = new FormUrlEncodedContent(new[]
                {
                    new KeyValuePair<string, string>(AuthConstants.ISGrantType, credentials.GrantType),
                    new KeyValuePair<string, string>(AuthConstants.ISClientID, credentials.ClientId),
                    new KeyValuePair<string, string>(AuthConstants.ISClientSecret, credentials.ClientSecret),
                    new KeyValuePair<string, string>(AuthConstants.ISScope, credentials.Scopes)
                })
            };
        }

        private void CacheToken(string cacheKey, TokenInfo token)
        {
            var cacheEntryOptions = new MemoryCacheEntryOptions
            {
                AbsoluteExpirationRelativeToNow = TimeSpan.FromSeconds(token.ExpirationInSeconds * _bufferFactor),
                Priority = CacheItemPriority.High
            };

            _memoryCache.Set(cacheKey, token, cacheEntryOptions);
        }

        private string GetCacheKey(ClientCredentials credentials)
        {
            var scopes = GetOrderScopesCacheKey(credentials.Scopes);
            return $"{credentials.GrantType}_{credentials.ClientId}_{scopes}";
        }

        private string GetOrderScopesCacheKey(string scopes)
            => string.Join("_", scopes.Split(' ').OrderBy(s => s));

        private async Task<string> GetErrorMessageAsync(HttpResponseMessage response)
        {
            var errorDetails = $"Status code: {(int)response.StatusCode}.";

            if (response.StatusCode == HttpStatusCode.BadRequest)
            {
                var errorResponse = await response.DeserializeAsync<TokenError>();
                errorDetails = errorResponse != null
                    ? $"Error details: {errorResponse.Error}." : errorDetails;
            }

            return StringUtils.FormatMessage(
                AuthConstants.ErrorWhileGetToken,
                response.RequestMessage!.RequestUri!,
                errorDetails);
        }

        private static HttpClient EnsureBaseAddressConfigured(HttpClient httpClient)
        {
            if (httpClient.BaseAddress == null)
                throw new InvalidOperationException(nameof(HttpClient.BaseAddress));

            if (!httpClient.BaseAddress.AbsoluteUri.EndsWith("/"))
            {
                httpClient.BaseAddress = new Uri(httpClient.BaseAddress.AbsoluteUri + "/");
            }

            return httpClient;
        }
    }
}
