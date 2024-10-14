namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers
{
    public static class AttributeHelper
    {
        public static bool HasAttribute<T>(this HttpContext context) where T : Attribute
            => context.GetEndpoint()?.Metadata?.GetMetadata<T>() != null;
    }
}
