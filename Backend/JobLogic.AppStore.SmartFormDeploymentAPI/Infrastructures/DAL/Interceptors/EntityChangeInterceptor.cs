using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Interceptors
{
    public class EntityChangeInterceptor : SaveChangesInterceptor
    {
        public override ValueTask<InterceptionResult<int>> SavingChangesAsync(
            DbContextEventData eventData,
            InterceptionResult<int> result,
            CancellationToken cancellationToken = default)
        {
            var context = eventData.Context;

            if (context != null)
            {
                var entries = context.ChangeTracker
                    .Entries<BaseEntity>()
                    .Where(x => x.State == EntityState.Added ||
                                x.State == EntityState.Modified)
                    .ToList();

                var minDate = new DateTime(1900, 1, 1);
                var utcNow = DateTimeOffset.UtcNow;

                foreach (var entry in entries)
                {
                    entry.Entity.UpdatedAt = utcNow;

                    if (entry.State == EntityState.Added &&
                        entry.Entity.CreatedAt <= minDate)
                    {
                        entry.Entity.CreatedAt = utcNow;
                        entry.Entity.UniqueId = Guid.NewGuid();
                    }
                }
            }

            return base.SavingChangesAsync(eventData, result, cancellationToken);
        }
    }
}
