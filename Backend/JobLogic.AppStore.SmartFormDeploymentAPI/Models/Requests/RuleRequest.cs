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
        public List<FormRuleRequest> Forms { get; set; } = [];
        public List<Guid> TradeGuids { get; set; } = [];
        public List<int> JobTypeIds { get; set; } = [];
        public List<int> AssetClassIds { get; set; } = [];
    }

    public class FormRuleRequest
    {
        [Required]
        public int FormId { get; set; }

        public bool IsRequiredOnAsset { get; set; }
        public bool IsRequiredOnVisit { get; set; }

        [Required]
        public List<CompanyFormShowOnTypes> ShowOns { get; set; } = [];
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
