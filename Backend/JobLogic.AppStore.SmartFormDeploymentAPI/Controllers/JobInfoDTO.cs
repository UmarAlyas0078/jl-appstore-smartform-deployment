using JobLogic.AppStore.SmartFormDeploymentAPI.Models;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    public class JobInfoDTO
    {
        public int JobId { get; set; }
        public Guid UniqueId { get; set; }
        public List<FormInfoDTO> Forms { get; set; } = [];
    }

    public class FormInfoDTO
    {
        public int FormId { get; set; }
        public List<CompanyFormShowOnTypes> ShowOns { get; set; } = [];
        public bool IsRequiredOnVisit { get; set; }
        public bool IsRequiredOnAsset { get; set; }
    }
}
