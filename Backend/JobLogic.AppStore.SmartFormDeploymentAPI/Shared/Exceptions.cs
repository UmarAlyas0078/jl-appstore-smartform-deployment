using System.Net;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Exceptions
{
    public class ValidationException : Exception
    {
        public string Title { get; } = null!;

        public HttpStatusCode StatusCode { get; }

        public ValidationException() : base()
        {
        }

        public ValidationException(string? message) : base(message)
        {
        }

        public ValidationException(string? message, Exception? innerException) : base(message, innerException)
        {
        }

        public ValidationException(
            HttpStatusCode? code = null!,
            string title = null!,
            string message = null!)
            : base(message ?? title ?? AppConstants.DefaultValidationErrorMessage)
        {
            StatusCode = code ?? HttpStatusCode.BadRequest;
            Title = title ?? AppConstants.DefaultValidationErrorTitle;
        }

    }
}
