namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    public class WebhookPayload
    {
        public Guid EventIdempotentId { get; set; }
        public string WebhookPayloadString { get; set; } = null!;
        public WebhookEvent WebhookEvent { get; set; }
    }

    public class JobUpdatedEvent
    {
        public int JobId { get; set; }
    }

    public class JobCreatedEvent
    {
        public int JobId { get; set; }
    }

    public class JobAssetAssignedEvent
    {
        public int JobId { get; set; }
    }

    public class FormUndeployedEvent
    {
        public int FormId { get; set; }
    }
}
