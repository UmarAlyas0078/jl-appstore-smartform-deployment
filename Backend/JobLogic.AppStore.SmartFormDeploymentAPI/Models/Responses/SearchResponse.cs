namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses
{
    public class SearchResponse<T>
    {
        public T Data { get; set; } = default!;
        public string Error { get; set; } = null!;
        public int Total { get; set; }
        public int CurrentPage { get; set; }
        public int PageSize { get; set; }
    }
}
