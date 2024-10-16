using System.Reflection;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers
{
    public static class NamespaceHelper
    {
        public static List<string> GetNamespacesOfFolder(string folderName)
        {
            var assembly = Assembly.GetExecutingAssembly();

            var namespaces = assembly.GetTypes()
                .Where(t => t.IsClass && t.Namespace != null && t.Namespace!.Contains(folderName))
                .Select(t => t.Namespace)
                .Distinct()
                .ToList();

            return namespaces!;
        }
    }
}
