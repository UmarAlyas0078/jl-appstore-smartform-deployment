namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class CompanyFormResponse
    {
        public int FormId { get; set; }

        public Guid UniqueId { get; set; }

        public string Name { get; set; } = null!;

        public string Type { get; set; } = null!;

        public string ReviewUrl { get; set; } = null!;

        public bool IsAsset { get; set; }

        public bool IsVisit { get; set; }

        public string Industry { get; set; } = null!;
    }
}
