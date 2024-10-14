namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Constants
{
    public static class AppConstants
    {
        #region Infras

        public const int UserContextAbsoluteExpiration = 10;
        public const int UserContextSlidingExpiration = 5;
        public const string ServicesNamespace = "Services";

        #endregion

        public const string DefaultErrorTitle = "Internal Server Error.";
        public const string DefaultValidationErrorTitle = "Invalid request.";
        public const string DefaultValidationErrorMessage = "This error indicates that there was an issue related to the user operation, which could be due to invalid input or a business logic violation. Please review your request parameters and ensure they comply with the expected format and business rules. If the issue persists, contact support with the error details for further assistance.";

        public const string AppStartedMessageLog = "Web host started in process #{ProcessId}.";
        public const string AppStoppingMessageLog = "Web host stopping in process #{ProcessId}.";
        public const string AppStoppedMessageLog = "Web host stopped in process #{ProcessId}.";

        public const string ErrorCompanyNotFound = "Company not found.";
    }
}
