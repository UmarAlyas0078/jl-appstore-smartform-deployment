using System.Security.Claims;
using Microsoft.Extensions.Caching.Memory;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Services;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Attributes;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using JobLogic.AppStore.SmartFormDeploymentAPI.Controllers;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Middlewares
{
    public class UserContextMiddleware
    {
        private readonly RequestDelegate _next;
        private readonly IMemoryCache _memoryCache;

        public UserContextMiddleware(
            RequestDelegate next,
            IMemoryCache memoryCache)
        {
            _next = next;
            _memoryCache = memoryCache;
        }

        public async Task InvokeAsync(HttpContext context)
        {
            //var userId = context.User?.FindFirstValue(ClaimTypes.NameIdentifier);

            //if (string.IsNullOrWhiteSpace(userId))
            //{
            //    ReturnUnauthorizedAccess(context);
            //    return;
            //}

            if (context.HasAttribute<IgnoreTenantVerificationAttribute>())
            {
                await _next(context);
                return;
            }

            var userId = context.Request.Headers["UserId"].FirstOrDefault();
            if (string.IsNullOrWhiteSpace(userId)) userId = "0";

            string? tenantId = null!;
            if (context.Request.Path.Value.StartsWith("/api/Webhook/"))
            {
                if (context.Request.ContentType != null && context.Request.ContentType.Contains("application/json"))
                {
                    context.Request.EnableBuffering();

                    using (var reader = new StreamReader(context.Request.Body, leaveOpen: true))
                    {
                        var body = await reader.ReadToEndAsync();
                        if (!string.IsNullOrWhiteSpace(body))
                        {
                            var a = System.Text.Json.JsonSerializer.Deserialize<TenancyEvent>(body);
                            tenantId = a?.TenantId.ToString();
                        }
                        context.Request.Body.Position = 0;
                    }
                }
            }
            else
            {
                tenantId = context.Request.Headers[AuthConstants.TenantIDHeaderKey].FirstOrDefault();
            }

            if (string.IsNullOrWhiteSpace(tenantId) || !Guid.TryParse(tenantId, out Guid tenantGuid))
            {
                await ReturnTenantNotFoundAsync(context);
                return;
            }

            var operationContext = context.RequestServices.GetRequiredService<IOperationContext>();

            string cacheKey = _memoryCache.GetUserInfoCacheKey(tenantId, userId);

            //if (!_memoryCache.TryGetCacheItem(cacheKey, out IOperationContext userContext))
            //{
                //var companyService = context.RequestServices.GetRequiredService<ICompanyService>();

                //var userInfo = await companyService.GetUserInfoAsync(userId, tenantGuid);

                //var companyInfo = await companyService.GetCompanyInfoAsync(userId, tenantGuid);

                var userInfo = new UserInfo() { UserId = int.Parse(userId) };

                var companyInfo = new CompanyInfo() { TenantId = tenantGuid };

                operationContext.SetContext(userInfo, companyInfo);

                //CacheUserContext(cacheKey, operationContext);
            //}
            //else
            //{
            //    operationContext.SetContext(userContext.User, userContext.Company);
            //}

            await _next(context);
        }

        private void CacheUserContext(string cacheKey, IOperationContext operationContext)
        {
            var cacheEntryOptions = new MemoryCacheEntryOptions
            {
                AbsoluteExpirationRelativeToNow = TimeSpan.FromMinutes(AppConstants.UserContextAbsoluteExpiration),
                SlidingExpiration = TimeSpan.FromMinutes(AppConstants.UserContextSlidingExpiration),
                Priority = CacheItemPriority.Low
            };

            _memoryCache.Set(cacheKey, operationContext, cacheEntryOptions);
        }

        private void ReturnUnauthorizedAccess(HttpContext context)
            => context.Response.StatusCode = StatusCodes.Status401Unauthorized;

        private async Task ReturnTenantNotFoundAsync(HttpContext context)
        {
            context.Response.StatusCode = StatusCodes.Status401Unauthorized;
            await context.Response.WriteAsync(StringUtils.FormatMessage(
                    AuthConstants.ErrorAuthFailed,
                    AuthConstants.ErrorTenantNotFound));
        }
    }
}
