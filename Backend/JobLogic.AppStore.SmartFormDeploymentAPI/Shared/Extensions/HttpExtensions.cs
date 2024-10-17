using System.Text.Json;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions
{
    public static class HttpExtensions
    {
        public static async Task<T?> DeserializeAsync<T>(this HttpResponseMessage response)
        {
            var stream = await response.Content.ReadAsStreamAsync();
            return JsonSerializer.Deserialize<T>(stream);
        }
    }
}
