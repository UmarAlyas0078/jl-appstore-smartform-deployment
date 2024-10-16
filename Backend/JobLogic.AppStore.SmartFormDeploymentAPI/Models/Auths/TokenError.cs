using Newtonsoft.Json;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models.Auths
{
    public class TokenError
    {
        [JsonProperty(PropertyName = "error")]
        public string Error { get; set; } = null!;
    }
}