namespace Joblogic.AppStore.SmartFormDeploymentAPI.Models.Auths
{
    public class ClientCredentials
    {
        public string ClientId { get; set; } = null!;
        public string ClientSecret { get; set; } = null!;
        public string Scopes { get; set; } = null!;
        public string GrantType { get; set; } = null!;

        public void ThrowIfInvalid()
        {
            if (string.IsNullOrWhiteSpace(ClientId))
                throw new ArgumentException(nameof(ClientId));

            if (string.IsNullOrWhiteSpace(ClientSecret))
                throw new ArgumentException(nameof(ClientSecret));

            if (string.IsNullOrWhiteSpace(Scopes))
                throw new ArgumentException(nameof(Scopes));

            if (string.IsNullOrWhiteSpace(GrantType))
                throw new ArgumentException(nameof(GrantType));
        }
    }
}
