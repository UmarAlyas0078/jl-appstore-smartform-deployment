using JobLogic.AppStore.SmartFormDeploymentAPI.Models;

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
        public TypeOfJob TypeOfJob { get;set; }
        public Guid JobUniqueId { get; set; }
    }

    public class JobCreatedEvent
    {
        public TypeOfJob TypeOfJob { get; set; }
        public Guid JobUniqueId { get; set; }
    }

    public class JobAssetAssignedEvent
    {
        public Guid JobUniqueId { get; set; }
    }

    public class FormUndeployedEvent
    {
        public int FormId { get; set; }
    }
}
