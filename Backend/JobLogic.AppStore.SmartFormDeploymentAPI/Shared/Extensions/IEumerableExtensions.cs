namespace JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions
{
    public static class IEumerableExtensions
    {
        public static List<T> Paginate<T>(this IEnumerable<T>? items, int? pageIndex, int? pageSize)
        {
            if (pageSize == int.MaxValue)
            {
                return items?.ToList() ?? [];
            }

            var validPageSize = pageSize.ValidatePageSize();

            var validPageIndex = pageIndex.ValidatePageIndex();

            return items?
                .Skip((validPageIndex - 1) * validPageSize)
                .Take(validPageSize).ToList() ?? [];
        }

        public static int ValidatePageSize(this int? pageSize)
        {
            if (pageSize == null || pageSize < 5)
                return 5;
            return pageSize > 50 ? 50 : pageSize.GetValueOrDefault();
        }

        public static int ValidatePageIndex(this int? pageIndex)
        {
            if (pageIndex == null || pageIndex < 1) return 1;
            return pageIndex.GetValueOrDefault();
        }
    }
}