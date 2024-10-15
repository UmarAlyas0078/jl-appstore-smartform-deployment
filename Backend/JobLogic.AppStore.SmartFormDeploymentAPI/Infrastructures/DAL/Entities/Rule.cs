using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities
{
    [Table("SmartFormDeployment_Rule", Schema = "Apps")]
    public class Rule : BaseEntity
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int Id { get; set; }

        public Guid UniqueId { get; set; }

        [Required]
        [MaxLength(1000)]
        public string Name { get; set; } = null!;

        [Required]
        public Guid TenantId { get; set; }

        public int? CustomerId { get; set; }

        public int? SiteId { get; set; }

        public Guid? AssetClassId { get; set; }

        public List<Guid> JobTypeIds { get; set; } = [];

        public List<Guid> TradeIds { get; set; } = [];

        public ICollection<Form> Forms { get; set; } = [];
    }
}
