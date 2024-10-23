using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text.Json.Serialization;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities
{
    [Table("SmartFormDeployment_Rule", Schema = "Apps")]
    public class Rule : BaseEntity
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int Id { get; set; }

        [Required]
        [MaxLength(1000)]
        public string Name { get; set; } = null!;

        [Required]
        public Guid TenantId { get; set; }

        public int? CustomerId { get; set; }

        public int? SiteId { get; set; }

        public List<int> AssetClassIds { get; set; } = [];

        public List<int> JobTypeIds { get; set; } = [];

        public List<Guid> TradeGuids { get; set; } = [];

        [JsonIgnore]
        public ICollection<Form> Forms { get; set; } = [];
    }
}
