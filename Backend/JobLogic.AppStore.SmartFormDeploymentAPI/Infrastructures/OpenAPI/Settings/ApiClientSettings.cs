namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.OpenAPI.Settings
{
    public class ApiClientSettings
    {
        public string BaseAddress { get; set; } = null!;
        public int? TimeoutInSeconds { get; set; }
        public IDictionary<string, string> DefaultRequestHeaders { get; set; } = new Dictionary<string, string>();
    }
}
