using System.ComponentModel.DataAnnotations;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class RuleRequest
    {
        public int Id { get; set; }

        [Required]
        public string Name { get; set; } = null!;
        public int? CustomerId { get; set; }
        public int? SiteId { get; set; }

        [Required]
        public List<FormRequest> Forms { get; set; } = [];
        public List<Guid> TradeIds { get; set; } = [];
        public List<Guid> JobTypeIds { get; set; } = [];
        public Guid? AssetClassId { get; set; }
    }

    public class FormRequest
    {
        public int Id { get; set; }

        [Required]
        public int RuleId { get; set; }

        [Required]
        public int FormId { get; set; }

        public bool IsRequiredOnAsset { get; set; }
        public bool IsRequiredOnVisit { get; set; }

        [Required]
        public List<CompanyFormShowOnTypes> ShowOns { get; set; } = [];
    }
}
