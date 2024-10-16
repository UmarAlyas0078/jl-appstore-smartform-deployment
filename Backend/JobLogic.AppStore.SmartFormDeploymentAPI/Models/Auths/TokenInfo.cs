using Newtonsoft.Json;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Models.Auths
{
    public class TokenInfo
    {
        [JsonProperty(PropertyName = "access_token")]
        public string AccessToken { get; set; } = null!;

        [JsonProperty(PropertyName = "token_type")]
        public string Scheme { get; set; } = null!;

        [JsonProperty(PropertyName = "expires_in")]
        public long ExpirationInSeconds { get; set; }
    }
}
