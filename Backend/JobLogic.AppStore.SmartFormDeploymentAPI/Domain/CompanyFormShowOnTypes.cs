using System.ComponentModel;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public enum CompanyFormShowOnTypes
    {
        [Description("Accept")]
        Accept = 0,
        [Description("Travel")]
        Travel = 1,
        [Description("Arrive")]
        Arrive = 2,
        [Description("Complete")]
        Complete = 3,
        [Description("Abandon Travel")]
        AbandonTravel = 4,
        [Description("Leave Site")]
        LeaveSite = 5,
        [Description("Reject")]
        Reject = 6,
        [Description("Abort")]
        Abort = 7,
        [Description("No Access")]
        NoAccess = 8
    }
}
