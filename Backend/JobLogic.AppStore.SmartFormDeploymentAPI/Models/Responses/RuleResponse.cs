namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class RuleResponse
    {
        public int Id { get; set; }

        public string Name { get; set; } = null!;
        public int? CustomerId { get; set; }
        public string CustomerName { get; set; } = null!;
        public string SiteName { get; set; } = null!;
        public int? SiteId { get; set; }

        public Guid? AssetClassId { get; set; }
        public string AssetClassName { get; set; } = null!;

        public List<IdNameResponse> JobTypes { get; set; } = [];
        public List<IdNameResponse> Trades { get; set; } = [];

        public List<FormResponse> Forms { get; set; } = [];
    }

    public class IdNameResponse
    {
        public int Id { get; set; }
        public string Name { get; set; } = null!;
        public Guid UniqueId { get; set; }
    }

    public class FormResponse
    {
        public int Id { get; set; }
        public int FormId { get; set; }
        public string Name { get; set; } = null!;
        public bool IsRequiredOnVisit { get; set; }
        public bool IsRequiredOnAsset { get; set; }

        public bool IsAsset { get; set; }
        public bool IsVisit { get; set; }

        public List<ShowOnResponse> ShowOns { get; set; } = [];
    }

    public class ShowOnResponse
    {
        public CompanyFormShowOnTypes ShowOn { get; set; }
        public string Name { get; set; } = null!;
    }
}
