namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses
{
    public class SearchResponse<T>
    {
        public T Data { get; set; }
        public string Error { get; set; } = null!;
    }
}
