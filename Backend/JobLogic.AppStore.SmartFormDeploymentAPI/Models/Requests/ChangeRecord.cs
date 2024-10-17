using Newtonsoft.Json;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Models
{
    public class ChangeRecord<T>
    {
        [JsonProperty]
        public T OriginValue { get; private set; }

        [JsonProperty]
        public T CurrentValue { get; private set; }

        [JsonConstructor]
        private ChangeRecord()
        {
        }

        public ChangeRecord(T originValue, T currentValue)
        {
            OriginValue = originValue;
            CurrentValue = currentValue;
        }
    }
}

