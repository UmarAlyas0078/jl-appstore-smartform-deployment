namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions
{
    public static class CollectionExtensions
    {
        public static bool IsNullOrEmpty<T>(this IEnumerable<T> collection)
            => collection?.Any() != true;
    }
}
