using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI.Settings;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models.Settings;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class AppSettings
    {
        public ConnectionStrings ConnectionStrings { get; set; } = null!;
        public ApiClientSettings InternalApiSettings { get; set; } = null!;
        public ApiClientSettings SampleApiSettings { get; set; } = null!;
        public IdentityServerSettings IdentityServerSettings { get; set; } = null!;
        public string CorsAllowedUrls { get; set; } = null!;
    }
}
