using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Interceptors
{
    public class SoftDeleteInterceptor : SaveChangesInterceptor
    {
        public override ValueTask<InterceptionResult<int>> SavingChangesAsync(
            DbContextEventData eventData,
            InterceptionResult<int> result,
            CancellationToken cancellationToken = default)
        {
            var context = eventData.Context;

            if (context != null)
            {
                var entries = context.ChangeTracker.Entries<BaseEntity>()
                    .Where(e => e.State == EntityState.Deleted);

                foreach (var entry in entries)
                {
                    entry.State = EntityState.Modified;
                    entry.Entity.IsDeleted = true;
                }
            }

            return base.SavingChangesAsync(eventData, result, cancellationToken);
        }

        public override ValueTask<int> SavedChangesAsync(
            SaveChangesCompletedEventData eventData,
            int result,
            CancellationToken cancellationToken = default)
        {
            var context = eventData.Context;

            if (context != null && result > 0)
            {
                var deletedEntities = context.ChangeTracker.Entries<BaseEntity>()
                    .Where(e => e.Entity.IsDeleted && e.State == EntityState.Modified);

                foreach (var entry in deletedEntities)
                {
                    context.Entry(entry.Entity).State = EntityState.Detached;
                }
            }

            return base.SavedChangesAsync(eventData, result, cancellationToken);
        }
    }
}
