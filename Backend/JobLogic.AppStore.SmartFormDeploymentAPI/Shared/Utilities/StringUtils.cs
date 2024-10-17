using System.ComponentModel;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Utilities
{
    public static class StringUtils
    {
        public static string FormatMessage(string format, params object[] args)
        {
            if (format == null)
            {
                return null;
            }

            if (args == null || !args.Any())
            {
                return format;
            }

            return string.Format(format, args);
        }

        public static List<T> GetValues<T>(this string input, string delimiter = ",")
        {
            if (string.IsNullOrWhiteSpace(input))
                return [];

            Type type = typeof(T);
            if (type.IsValueType || type == typeof(string))
            {
                TypeConverter converter = TypeDescriptor.GetConverter(type);
                return (from x in input.Split(new string[1] { delimiter }, StringSplitOptions.RemoveEmptyEntries)
                        where !string.IsNullOrWhiteSpace(x)
                        select x.Trim() into it
                        where converter.IsValid(it)
                        select it into x
                        select (T)converter.ConvertFromString(x)).ToList();
            }

            return [];
        }
    }
}
