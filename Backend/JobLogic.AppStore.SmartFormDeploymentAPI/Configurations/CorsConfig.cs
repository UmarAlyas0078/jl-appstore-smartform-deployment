using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class CorsConfig
    {
        public const string CorsPolicy = "AllowSpecificOrigin";

        public static void AddCors(
            this IServiceCollection services,
            IConfiguration config,
            IWebHostEnvironment env)
        {
            services.AddCors(options =>
            {
                var allowedOrigins = config.Get<AppSettings>().CorsAllowedUrls.GetValues<string>();

                if (env.IsDevelopment())
                {
                    // Allow localhost only in the development environment
                    allowedOrigins.Add("http://localhost:5173");
                    allowedOrigins.Add("https://localhost:5173");
                }

                options.AddPolicy(CorsPolicy,
                    builder =>
                    {
                        builder.WithOrigins(allowedOrigins.ToArray())
                            .AllowAnyHeader()
                            .AllowAnyMethod()
                            .AllowCredentials();
                    });
            });
        }
    }
}
