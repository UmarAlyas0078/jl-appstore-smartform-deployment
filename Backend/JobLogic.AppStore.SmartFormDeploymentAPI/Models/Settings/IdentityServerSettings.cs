namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class IdentityServerSettings
    {
        public string BaseUrl { get; set; } = null!;
        public string ClientId { get; set; } = null!;
        public string ClientSecret { get; set; } = null!;
        public string Scope { get; set; } = null!;
        public string GrantType { get; set; } = null!;
    }
}
