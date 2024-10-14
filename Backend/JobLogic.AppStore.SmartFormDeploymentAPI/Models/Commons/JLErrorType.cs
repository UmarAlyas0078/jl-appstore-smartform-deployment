using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Exceptions;
using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities;
using System.Net;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class JLErrorType
    {
        public JLErrorType(
            string message = null!,
            string internalMessage = null!,
            HttpStatusCode code = HttpStatusCode.BadRequest)
        {
            Code = code;
            Message = message;
            InternalMessage = internalMessage;
        }

        public HttpStatusCode Code { get; }

        public string Message { get; }

        public string InternalMessage { get; }

        public void Throw(params object[] args)
            => throw new ValidationException(Code, Message, StringUtils.FormatMessage(InternalMessage, args) ?? Message);
    }
}
