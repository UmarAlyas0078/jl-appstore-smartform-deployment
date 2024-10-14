using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using System.Net.Http.Headers;
using System.Net.Mime;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class IdentityServerConfig
    {
        public static void AddIdentityServerClient(
            this IServiceCollection services,
            IConfiguration configuration)
        {
            var settings = configuration.Get<AppSettings>()!.IdentityServerSettings;
            ;
            services.AddHttpClient<IIdentityServerClient, IdentityServerClient>(client =>
            {
                client.BaseAddress = new Uri(settings.BaseUrl);
                client.DefaultRequestHeaders.Accept.Clear();
                client.DefaultRequestHeaders.Accept.Add(
                    new MediaTypeWithQualityHeaderValue(MediaTypeNames.Application.Json));
            });
        }
    }
}
