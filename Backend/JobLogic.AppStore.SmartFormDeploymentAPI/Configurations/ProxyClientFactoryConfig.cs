using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients.DelegatingHandlers;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI.Settings;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class ProxyClientFactoryConfig
    {
        public static void AddProxyClientFactory(
            this IServiceCollection services,
            IWebHostEnvironment hostEnvironment,
            Func<IServiceProvider, AppSettings> configFunc)
        {
            services.AddSingleton<IProxyClientFactory>(x =>
            {
                var config = configFunc(x);

                var clientSettings = new Dictionary<Type, ApiClientSettings>
                {
                    { typeof(InternalApiClient), config.InternalApiSettings }
                };

                var httpClientFactory = x.GetService<IHttpClientFactory>();

                return new ProxyClientFactory(httpClientFactory!, clientSettings);
            });

            #region Customize Clients

            services.ConfigureInternalApiClient(hostEnvironment, configFunc);

            #endregion
        }

        private static void ConfigureInternalApiClient(
            this IServiceCollection services,
            IWebHostEnvironment hostEnvironment,
            Func<IServiceProvider, AppSettings> configFunc)
        {
            services.AddTransient<InternalApiMessageHandler>();

            services.AddHttpClient(nameof(InternalApiClient))
                .AddHttpMessageHandler<InternalApiMessageHandler>()
                .ConfigureServerCertificateValidation(hostEnvironment.IsDevelopment());
        }

        private static IHttpClientBuilder ConfigureServerCertificateValidation(
            this IHttpClientBuilder builder,
            bool ignoreCertErrors)
        {
            if (!ignoreCertErrors)
            {
                return builder;
            }

            return builder.ConfigurePrimaryHttpMessageHandler(() => new HttpClientHandler
            {
                ServerCertificateCustomValidationCallback = (message, cert, chain, errors) => true
            });
        }
    }
}
