using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Models;

namespace OKRManagementSystem.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : base(options)
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Objective> Objectives { get; set; }
        public DbSet<KeyResult> KeyResults { get; set; }
        public DbSet<ProgressUpdate> ProgressUpdates { get; set; }
        public DbSet<Comment> Comments { get; set; }
        public DbSet<Notification> Notifications { get; set; }
        public DbSet<ManagerTeam> ManagerTeams { get; set; }
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Configure User relationships
            modelBuilder.Entity<User>()
                .HasMany(u => u.CreatedObjectives)
                .WithOne(o => o.CreatedBy)
                .HasForeignKey(o => o.CreatedById)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<User>()
                .HasMany(u => u.AssignedObjectives)
                .WithOne(o => o.AssignedTo)
                .HasForeignKey(o => o.AssignedToId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<User>()
                .HasMany(u => u.AssignedKeyResults)
                .WithOne(kr => kr.AssignedTo)
                .HasForeignKey(kr => kr.AssignedToId)
                .OnDelete(DeleteBehavior.Restrict);

            // Configure Objective relationships
            modelBuilder.Entity<Objective>()
                .HasMany(o => o.KeyResults)
                .WithOne(kr => kr.Objective)
                .HasForeignKey(kr => kr.ObjectiveId)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure KeyResult relationships
            modelBuilder.Entity<KeyResult>()
                .HasMany(kr => kr.ProgressUpdates)
                .WithOne(pu => pu.KeyResult)
                .HasForeignKey(pu => pu.KeyResultId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<KeyResult>()
                .HasMany(kr => kr.Comments)
                .WithOne(c => c.KeyResult)
                .HasForeignKey(c => c.KeyResultId)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure ProgressUpdate relationships
            modelBuilder.Entity<ProgressUpdate>()
                .HasOne(pu => pu.UpdatedBy)
                .WithMany(u => u.ProgressUpdates)
                .HasForeignKey(pu => pu.UpdatedById)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<ProgressUpdate>()
                .HasOne(pu => pu.ApprovedBy)
                .WithMany()
                .HasForeignKey(pu => pu.ApprovedById)
                .OnDelete(DeleteBehavior.Restrict);

            // Configure Comment relationships
            modelBuilder.Entity<Comment>()
                .HasOne(c => c.Commenter)
                .WithMany(u => u.Comments)
                .HasForeignKey(c => c.CommenterId)
                .OnDelete(DeleteBehavior.Restrict);

            // Configure Notification relationships
            modelBuilder.Entity<Notification>()
                .HasOne(n => n.Recipient)
                .WithMany(u => u.Notifications)
                .HasForeignKey(n => n.RecipientId)
                .OnDelete(DeleteBehavior.Cascade);

            // Add unique constraints
            modelBuilder.Entity<User>()
                .HasIndex(u => u.Email)
                .IsUnique();

            // Configure decimal precision
            modelBuilder.Entity<KeyResult>()
                .Property(kr => kr.TargetValue)
                .HasPrecision(18, 2);

            modelBuilder.Entity<KeyResult>()
                .Property(kr => kr.CurrentValue)
                .HasPrecision(18, 2);

            modelBuilder.Entity<ProgressUpdate>()
                .Property(pu => pu.CurrentValue)
                .HasPrecision(18, 2);

            modelBuilder.Entity<ManagerTeam>(entity =>
    {
        entity.HasIndex(e => new { e.ManagerId, e.EmployeeId }).IsUnique();

        entity.HasOne(e => e.Manager)
            .WithMany()
            .HasForeignKey(e => e.ManagerId)
            .OnDelete(DeleteBehavior.Restrict);

        entity.HasOne(e => e.Employee)
            .WithMany()
            .HasForeignKey(e => e.EmployeeId)
            .OnDelete(DeleteBehavior.Restrict);
    });
        }
    }
}
