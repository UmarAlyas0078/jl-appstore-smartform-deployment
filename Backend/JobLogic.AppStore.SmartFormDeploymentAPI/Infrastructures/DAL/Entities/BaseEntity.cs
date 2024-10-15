namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities
{
    public abstract class BaseEntity
    {
        public Guid UniqueId { get; set; }
        public bool IsDeleted { get; set; }
        public DateTimeOffset UpdatedAt { get; set; }
        public DateTimeOffset CreatedAt { get; set; }
        public byte[] RowVersion { get; set; } = null!;
    }
}