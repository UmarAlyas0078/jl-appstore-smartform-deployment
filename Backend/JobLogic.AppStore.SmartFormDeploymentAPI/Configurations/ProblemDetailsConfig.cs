using Hellang.Middleware.ProblemDetails;
using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Exceptions;
using Microsoft.AspNetCore.Mvc;
using System.Net;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Configurations
{
    public static class ProblemDetailsConfig
    {
        private const string _exception = "exception";

        private static readonly List<HttpStatusCode> _exposedStatuses =
            [
                HttpStatusCode.BadRequest,
                HttpStatusCode.Forbidden,
                HttpStatusCode.NotFound,
                HttpStatusCode.Unauthorized
            ];

        public static IServiceCollection ConfigureProblemDetails(this IServiceCollection services)
        {
            return services.AddProblemDetails(options =>
            {
                options.GetTraceId = ctx => null;
                options.IncludeExceptionDetails = (ctx, ex) => ctx.IncludeExceptionDetails();
                options.ShouldLogUnhandledException = (ctx, ex, problemDetails) => ShouldLog(ex);
                options.OnBeforeWriteDetails = (ctx, details) => details.OnBeforeWriteDetails(ctx.RequestServices);
                options.Map<ValidationException>(ex => ex.ToProblemDetails());
                options.Map<ApiException>(ex => ex.ToProblemDetails());
            });
        }

        private static ProblemDetails ToProblemDetails(this ValidationException ex)
        {
            return new ProblemDetails
            {
                Title = ex.Title,
                Status = (int)ex.StatusCode,
                Detail = ex.Message
            };
        }

        private static ProblemDetails ToProblemDetails(this ApiException ex)
        {
            var title = AppConstants.DefaultErrorTitle;
            var status = (int)HttpStatusCode.InternalServerError;

            if (ex.ShouldExpose())
            {
                title = ex.Response ?? title;
                status = ex.StatusCode;
            }

            return new ProblemDetails
            {
                Title = title,
                Status = status,
                Detail = ex.Message
            };
        }

        private static ProblemDetails OnBeforeWriteDetails(
            this ProblemDetails problemDetails,
            IServiceProvider serviceProvider)
        {
            if (problemDetails?.Extensions?.ContainsKey(_exception) == true)
            {
                var env = serviceProvider.GetRequiredService<IWebHostEnvironment>();

                if (!env.IsDevelopment())
                {
                    problemDetails.Extensions.Remove(_exception);
                }
            }

            return problemDetails!;
        }

        private static bool IncludeExceptionDetails(this HttpContext ctx)
        {
            var env = ctx.RequestServices.GetRequiredService<IWebHostEnvironment>();
            return env.IsDevelopment();
        }

        private static bool ShouldLog(this Exception ex)
            => ex is not ValidationException &&
               !(ex is ApiException apiException && ShouldExpose(apiException));

        private static bool ShouldExpose(this ApiException ex)
            => _exposedStatuses.Contains((HttpStatusCode)ex.StatusCode);
    }
}