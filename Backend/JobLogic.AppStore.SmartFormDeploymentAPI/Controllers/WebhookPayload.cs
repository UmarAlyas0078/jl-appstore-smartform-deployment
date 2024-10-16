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
        public class ChangeRecorderModel
        {
            public ChangeRecord<Guid> UniqueId { get; set; } = null!;
            public ChangeRecord<string> StringId { get; set; } = null!;
            public ChangeRecord<string> Description { get; set; } = null!;
            public ChangeRecord<string> StatusId { get; set; } = null!;
            public ChangeRecord<string> Contact { get; set; } = null!;
            public ChangeRecord<string> OrderNumber { get; set; } = null!;
            public ChangeRecord<string> Telephone { get; set; } = null!;
            public ChangeRecord<string> CustomReference { get; set; } = null!;
            public ChangeRecord<DateTime> DateLogged { get; set; } = null!;
            public ChangeRecord<DateTime?> DateComplete { get; set; } = null!;
            public ChangeRecord<DateTime?> NextContactDate { get; set; } = null!;
            public ChangeRecord<int> SiteId { get; set; } = null!;
            public ChangeRecord<int> CustomerId { get; set; } = null!;
            public ChangeRecord<int> AssignedUserId { get; set; } = null!;
            public ChangeRecord<int> LoggedByUserId { get; set; } = null!;
            public ChangeRecord<string> JobTypeID { get; set; } = null!;
            public ChangeRecord<string> PriorityID { get; set; } = null!;
            public ChangeRecord<Guid?> TradeId { get; set; } = null!;
            public ChangeRecord<int> TypeOfJobId { get; set; } = null!;
            public ChangeRecord<DateTime?> TargetCompletionDate { get; set; } = null!;
            public ChangeRecord<DateTime?> AppointmentDate { get; set; } = null!;
            public ChangeRecord<string> JobCategoryId { get; set; } = null!;
            public ChangeRecord<bool> IsSuspended { get; set; } = null!;
            public ChangeRecord<bool> IsRequireApproval { get; set; } = null!;
            public ChangeRecord<DateTime?> ApprovedDate { get; set; } = null!;
            public ChangeRecord<bool> IsFrozen { get; set; } = null!;
            public ChangeRecord<string> JobUserReferenceFieldValue { get; set; } = null!;
            public ChangeRecord<Guid?> JobUserReferenceDropdownListValue { get; set; } = null!;
        }
        public int Id { get; set; }
        public byte[] Version { get; set; } = null!;
        public ChangeRecorderModel ChangeRecorder { get; set; } = null!;
        public Guid EventIdempotentId { get; set; }
        public Guid UniqueId { get; set; }
        public DateTime EventDateRaisedUTC { get; set; }
    }

    public class JobCreatedEvent
    {
        public TypeOfJob TypeOfJob { get; set; }
        public Guid JobUniqueId { get; set; }
    }

    public class JobAssetChangedEvent
    {
        public Guid JobUniqueId { get; set; }
    }

    public class FormUndeployedEvent
    {
        public List<Guid> FormUniqueIds { get; set; } = [];
    }
}
