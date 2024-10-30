using Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL.Entities;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.ChangeTracking;
using System.Linq.Expressions;
using System.Text.Json;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Infrastructures.DAL
{
    public interface IAppDbContext
    {
        DbSet<Rule> Rules { get; set; }
        DbSet<Form> Forms { get; set; }

        Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
    }

    public class AppDbContext : DbContext, IAppDbContext
    {
        private const string ErrorBaseEntityInheritance = "Entity {0} must inherit from BaseEntity.";

        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

        #region DbSets

        public DbSet<Rule> Rules { get; set; }
        public DbSet<Form> Forms { get; set; }

        #endregion

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
#if DEBUG
            optionsBuilder.LogTo(x => System.Diagnostics.Debug.WriteLine($"{nameof(AppDbContext)} sql: " + x));
#endif
            base.OnConfiguring(optionsBuilder);
        }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Rule>()
                .HasMany(rule => rule.Forms)
                .WithOne(form => form.Rule)
                .HasForeignKey(form => form.RuleId);

            var intComparer = new ValueComparer<List<int>>(
                (c1, c2) => c1.SequenceEqual(c2),
                c => c.Aggregate(0, (a, v) => HashCode.Combine(a, v.GetHashCode())),
                c => c.ToList());

            var guidComparer = new ValueComparer<List<Guid>>(
                (c1, c2) => c1.SequenceEqual(c2),
                c => c.Aggregate(0, (a, v) => HashCode.Combine(a, v.GetHashCode())),
                c => c.ToList());

            var showOnComparer = new ValueComparer<List<CompanyFormShowOnTypes>>(
                (c1, c2) => c1.SequenceEqual(c2),
                c => c.Aggregate(0, (a, v) => HashCode.Combine(a, v.GetHashCode())),
                c => c.ToList());

            JsonSerializerOptions options = null!;
            modelBuilder.Entity<Rule>()
                .Property(rule => rule.JobTypeIds)
                .HasConversion(
                    v => JsonSerializer.Serialize(v, options),
                    v => JsonSerializer.Deserialize<List<int>>(v, options) ?? new List<int>(),
                    intComparer);

            modelBuilder.Entity<Rule>()
                .Property(rule => rule.AssetClassIds)
                .HasConversion(
                    v => JsonSerializer.Serialize(v, options),
                    v => JsonSerializer.Deserialize<List<int>>(v, options) ?? new List<int>(),
                    intComparer);

            modelBuilder.Entity<Rule>()
                .Property(rule => rule.TradeGuids)
                .HasConversion(
                    v => JsonSerializer.Serialize(v, options),
                    v => JsonSerializer.Deserialize<List<Guid>>(v, options) ?? new List<Guid>(),
                    guidComparer);

            modelBuilder.Entity<Form>()
                .Property(form => form.ShowOns)
                .HasConversion(
                    v => JsonSerializer.Serialize(v, options),
                    v => JsonSerializer.Deserialize<List<CompanyFormShowOnTypes>>(v, options) ?? new List<CompanyFormShowOnTypes>(),
                    showOnComparer);

            base.OnModelCreating(modelBuilder);

            foreach (var entityType in modelBuilder.Model.GetEntityTypes())
            {
                if (!typeof(BaseEntity).IsAssignableFrom(entityType.ClrType))
                {
                    throw new InvalidOperationException(string.Format(ErrorBaseEntityInheritance, entityType.ClrType.Name));
                }
            }

            foreach (var entityType in modelBuilder.Model.GetEntityTypes()
                .Where(e => typeof(BaseEntity).IsAssignableFrom(e.ClrType)))
            {
                modelBuilder.Entity(entityType.ClrType)
                    .HasQueryFilter(GetSoftDeleteFilterExpression(entityType.ClrType));

                modelBuilder.Entity(entityType.ClrType)
                    .Property(nameof(BaseEntity.RowVersion))
                    .IsRowVersion();
            }
        }

        private static LambdaExpression GetSoftDeleteFilterExpression(Type entityType)
        {
            var param = Expression.Parameter(entityType, "e");
            var prop = Expression.Property(param, nameof(BaseEntity.IsDeleted));
            var condition = Expression.Equal(prop, Expression.Constant(false));
            var lambda = Expression.Lambda(condition, param);
            return lambda;
        }
    }
}