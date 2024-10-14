namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class CompanyFormResponse
    {
        public int FormId { get; set; }

        public Guid UniqueId { get; set; }

        public string Name { get; set; } = null!;

        public string Type { get; set; } = null!;

        public bool RequiredOnAsset { get; set; }

        public bool RequiredOnVisit { get; set; }

        public List<int> ShowOn { get; set; } = [];
    }
}
