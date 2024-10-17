namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    public class JobInfoDTO
    {
        public int JobId { get; set; }
        public List<int> FormIds { get; set; } = [];
    }
}
