using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.HttpClients;
using Joblogic.AppStore.SmartFormDeploymentAPI.Models.JL;
//using Joblogic.AppStore.SmartFormDeploymentAPI.Models.Requests;
//using Joblogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using X.PagedList;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions
{
    public static class InternalApiMapperExtensions
    {
        #region API to APP

        //public static SearchCustomerResponse ToAppModel(
        //    this GetCustomersResponse response)
        //{
        //    return new SearchCustomerResponse
        //    {
        //        Customers = new StaticPagedList<CustomerInfo>(
        //        response.Customers.Select(m => new CustomerInfo()
        //        {
        //            Id = m.Id,
        //            Name = m.Name,
        //            Active = m.Active,
        //            Contact = m.Contact,
        //            Address1 = m.Address1,
        //            Address2 = m.Address2,
        //            Address3 = m.Address3,
        //            Address4 = m.Address4,
        //            PostCode = m.Postcode,
        //            Telephone = m.Telephone,
        //            EmailAddress = m.EmailAddress,
        //            AccountNumber = m.AccountNumber,
        //            AccountManager = m.AccountManager,
        //            AccountManagerId = m.AccountManagerId,
        //            CustomReference = m.CustomReference,
        //            CustomerTelephone = m.CustomerTelephone,
        //        }),
        //        response.PageIndex,
        //        response.PageSize,
        //        response.TotalCount),
        //        TotalCount = response.TotalCount
        //    };
        //}

        public static TenantInfo ToAppModel(this TenantLoginResponse response)
            => new()
            {
                TenantId = response.TenantId,
                CompanyName = response.CompanyName,
                IndustryName = response.IndustryName,
                LogoUrl = response.LogoUrl,
            };

        #endregion

        #region Requests

        //public static GetCustomersRequest ToApiRequest(
        //    this SearchCustomersRequest request)
        //    => new GetCustomersRequest
        //    {
        //        SearchTerm = request.SearchTerm,
        //        PageIndex = request.PageIndex,
        //        PageSize = request.PageSize,
        //        OrderBy = (CustomerOrderBy)request.OrderBy,
        //        SelectedTab = (CustomerSearch_Tab)request.SelectedTab,
        //        TagIds = request.TagIds
        //    };

        #endregion
    }
}
