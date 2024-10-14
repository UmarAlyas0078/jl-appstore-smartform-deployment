using Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Enums;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Models
{
    public interface IOperationContext
    {
        UserInfo User { get; }
        CompanyInfo Company { get; }
        void SetUserInfo(UserInfo userInfo);
        void SetCompanyInfo(CompanyInfo companyInfo);
        void SetContext(UserInfo userInfo, CompanyInfo companyInfo);
    }

    public class OperationContext : IOperationContext
    {
        public UserInfo User { get; private set; } = new UserInfo();
        public CompanyInfo Company { get; private set; } = new CompanyInfo();

        public void SetUserInfo(UserInfo userInfo)
        {
            User = userInfo ?? new UserInfo();
        }

        public void SetCompanyInfo(CompanyInfo companyInfo)
        {
            Company = companyInfo ?? new CompanyInfo();
        }

        public void SetContext(UserInfo userInfo, CompanyInfo companyInfo)
        {
            SetUserInfo(userInfo);
            SetCompanyInfo(companyInfo);
        }
    }

    public class CompanyInfo
    {
        public int Id { get; set; }
        public string Name { get; set; } = null!;
        public string Aliases { get; set; } = null!;
        public string Address1 { get; set; } = null!;
        public string Address2 { get; set; } = null!;
        public string Address3 { get; set; } = null!;
        public string Address4 { get; set; } = null!;
        public string Postcode { get; set; } = null!;
        public string MainTelephone { get; set; } = null!;
        public string Email { get; set; } = null!;
        public string Website { get; set; } = null!;
        public string Logo { get; set; } = null!;
        public string Currency { get; set; } = null!;
        public string Country { get; set; } = null!;
        public string CountryCode { get; set; } = null!;
        public Guid TenantId { get; set; }
    }

    public class UserInfo
    {
        public string EmailAddress { get; set; } = null!;
        public Guid UserGuidId { get; set; }
        public int UserId { get; set; }
        public int JoblogicId { get; set; }
        public Guid SecurityStamp { get; set; }
        public List<UserPermission> Permissions { get; set; } = null!;
    }
}
