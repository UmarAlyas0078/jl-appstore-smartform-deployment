using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities
{
    [Table("SmartFormDeployment_Form", Schema = "Apps")]
    public class Form : BaseEntity
    {
        [Key]
        public int Id { get; set; }

        public Guid UniqueId { get; set; }

        [Required]
        [ForeignKey(nameof(Rule))]
        public int RuleId { get; set; }

        [Required]
        public int FormId { get; set; }

        public bool IsRequiredOnVisit { get; set; }
        public bool IsRequiredOnAsset { get; set; }

        public List<CompanyFormShowOnTypes> ShowOns { get; set; } = [];

        [Required]
        public Guid TenantId { get; set; }

        public Rule Rule { get; set; } = null!;
    }
}
