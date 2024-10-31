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

        public List<IdNameResponse> AssetClasses { get; set; } = [];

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

    public class SiteResponse
    {
        public int Id { get; set; }
        public string Name { get; set; } = null!;
        public Guid UniqueId { get; set; }
        public int CustomerId { get; set; }
        public string CustomerStringId { get; set; } = null!;
        public string CustomerName { get; set; } = null!;
        public string JobTypeIds { get; set; } = null!;
        public string JobCategoryIds { get; set; } = null!;
        public string Contact { get; set; } = null!;
        public string Postcode { get; set; } = null!;
        public string Telephone { get; set; } = null!;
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
        public int Id { get; set; }
        public string Name { get; set; } = null!;
    }
}
