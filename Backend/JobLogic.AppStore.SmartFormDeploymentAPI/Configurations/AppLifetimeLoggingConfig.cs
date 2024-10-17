using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using System.Diagnostics;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class AppLifetimeLoggingConfig
    {
        public static void AddAppLifetimeLogging(this IServiceCollection services)
        {
            services.AddSingleton<ApplicationLifetimeLogger>();
        }

        public static void UseAppLifetimeLogging(this IApplicationBuilder app)
        {
            app.ApplicationServices.GetRequiredService<ApplicationLifetimeLogger>().Setup();
        }
    }

    public class ApplicationLifetimeLogger
    {
        private readonly IHostApplicationLifetime _appLifetime;
        private readonly ILogger<ApplicationLifetimeLogger> _logger;

        public ApplicationLifetimeLogger(
            IHostApplicationLifetime appLifetime,
            ILogger<ApplicationLifetimeLogger> logger)
        {
            _logger = logger;
            _appLifetime = appLifetime;
        }

        public void Setup()
        {
            _appLifetime.ApplicationStarted.Register(
                () => _logger.LogInformation(AppConstants.AppStartedMessageLog, Process.GetCurrentProcess().Id));
            _appLifetime.ApplicationStopping.Register(
                () => _logger.LogInformation(AppConstants.AppStoppingMessageLog, Process.GetCurrentProcess().Id));
            _appLifetime.ApplicationStopped.Register(
                () => _logger.LogInformation(AppConstants.AppStoppedMessageLog, Process.GetCurrentProcess().Id));
        }
    }
}
