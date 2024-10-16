using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI.Settings;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI
{
    public interface IProxyClientFactory
    {
        T CreateClient<T>() where T : class;
    }

    public class ProxyClientFactory : IProxyClientFactory
    {
        private readonly IHttpClientFactory _httpClientFactory;
        private readonly Dictionary<Type, ApiClientSettings> _clientSettings;

        public ProxyClientFactory(
            IHttpClientFactory httpClientFactory,
            Dictionary<Type, ApiClientSettings> clientSettings)
        {
            _clientSettings = clientSettings;
            _httpClientFactory = httpClientFactory;
        }

        public T CreateClient<T>() where T : class
        {
            var clientType = typeof(T);
            var constructor = clientType.GetConstructor(new[] { typeof(string), typeof(HttpClient) });
            if (constructor == null)
            {
                throw new InvalidOperationException($"Type {clientType.Name} is not a valid NSwag client. Expected constructor not found.");
            }

            var httpClient = _httpClientFactory.CreateClient(clientType.Name);

            ApiClientSettings settings = GetSettingsForClient<T>();

            ConfigureHttpClient(httpClient, settings);

            var instance = Activator.CreateInstance(typeof(T), settings.BaseAddress, httpClient);

            if (instance is null)
                throw new InvalidOperationException($"Failed to create instance of {typeof(T).Name}");

            return (T)instance;
        }

        private static void ConfigureHttpClient(
            HttpClient httpClient,
            ApiClientSettings settings)
        {
            if (settings.TimeoutInSeconds.HasValue)
            {
                httpClient.Timeout = TimeSpan.FromSeconds(settings.TimeoutInSeconds.Value);
            }

            if (!settings.DefaultRequestHeaders.IsNullOrEmpty())
            {
                foreach (KeyValuePair<string, string> header in settings.DefaultRequestHeaders)
                {
                    httpClient.DefaultRequestHeaders.Add(header.Key, header.Value);
                }
            }
        }

        private ApiClientSettings GetSettingsForClient<T>() where T : class
        {
            var clientType = typeof(T);

            if (_clientSettings.TryGetValue(clientType, out var settings))
            {
                return settings;
            }

            throw new InvalidOperationException($"No settings found for client type {clientType.Name}");
        }
    }
}
