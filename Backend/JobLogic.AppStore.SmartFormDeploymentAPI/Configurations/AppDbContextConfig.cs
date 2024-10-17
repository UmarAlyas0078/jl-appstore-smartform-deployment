using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Interceptors;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class AppDbContextConfig
    {
        public static IServiceCollection AddAppDbContext(
            this IServiceCollection services,
            Func<IServiceProvider, AppSettings> configFunc)
        {
            services.AddSingleton<EntityChangeInterceptor>();
            services.AddSingleton<SoftDeleteInterceptor>();

            services.AddDbContext<IAppDbContext, AppDbContext>((provider, options) => options
                .UseSqlServer(
                    configFunc(provider).ConnectionStrings.DefaultConnection,
                    o => o.EnableRetryOnFailure())
                .AddInterceptors
                (
                    provider.GetRequiredService<EntityChangeInterceptor>(),
                    provider.GetRequiredService<SoftDeleteInterceptor>()
                ));

            return services;
        }
    }
}
