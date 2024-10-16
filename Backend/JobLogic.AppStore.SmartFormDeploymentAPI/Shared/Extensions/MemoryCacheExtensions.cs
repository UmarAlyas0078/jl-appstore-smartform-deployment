using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;
using Microsoft.Extensions.Caching.Memory;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions
{
    public static class MemoryCacheExtensions
    {
        public static bool TryGetCacheItem<T>(this IMemoryCache memoryCache, string key, out T value)
        {
            if (memoryCache.TryGetValue(key, out object? cacheItem))
            {
                value = (T)cacheItem;

                return cacheItem is not null;
            }

            value = default(T);

            return false;
        }

        public static string GetUserInfoCacheKey(this IMemoryCache memoryCache, string tenantId, string userId)
            => StringUtils.FormatMessage(MemoryCacheConstants.UserInfoCacheKey, tenantId, userId);
    }
}
