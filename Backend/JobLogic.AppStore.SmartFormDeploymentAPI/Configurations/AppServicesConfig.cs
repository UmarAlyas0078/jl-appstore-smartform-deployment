using Joblogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class AppServicesConfig
    {
        public static void AddAppServices(this IServiceCollection services)
        {
            var servicesNamespaces = NamespaceHelper.GetNamespacesOfFolder(AppConstants.ServicesNamespace);

            services.Scan(scan => scan
            .FromAssembliesOf(typeof(Program))
            .AddClasses(classes => classes.InNamespaces(servicesNamespaces))
            .AsImplementedInterfaces()
            .WithTransientLifetime());

            services.AddScoped<IOperationContext, OperationContext>();
        }
    }
}
