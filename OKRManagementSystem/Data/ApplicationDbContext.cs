using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Models;

namespace OKRManagementSystem.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : base(options){}

        public DbSet<User> Users { get; set; }
        public DbSet<Objective> Objectives { get; set; }
        public DbSet<KeyResult> KeyResults { get; set; }
        public DbSet<ProgressUpdate> ProgressUpdates { get; set; }
        public DbSet<Comment> Comments { get; set; }
        public DbSet<Notification> Notifications { get; set; }
        public DbSet<ManagerTeam> ManagerTeams { get; set; }
        public DbSet<AdminProgress> AdminProgresses { get; set; }
        public DbSet<Department> Departments { get; set; }
        public DbSet<Designation> Designations { get; set; }
        public DbSet<OtpVerification> OtpVerifications { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // User to Department (optional)
            modelBuilder.Entity<User>(entity =>
            {
                entity.HasOne(u => u.Department)
                    .WithMany(d => d.Users)
                    .HasForeignKey(u => u.DepartmentId)
                    .OnDelete(DeleteBehavior.SetNull);

                entity.HasOne(u => u.Designation)
                    .WithMany(d => d.Users)
                    .HasForeignKey(u => u.DesignationId)
                    .OnDelete(DeleteBehavior.SetNull);

                entity.HasIndex(u => u.Email)
                    .IsUnique();

                // Relationships for objectives & key results
                entity.HasMany(u => u.CreatedObjectives)
                    .WithOne(o => o.CreatedBy)
                    .HasForeignKey(o => o.CreatedById)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasMany(u => u.AssignedObjectives)
                    .WithOne(o => o.AssignedTo)
                    .HasForeignKey(o => o.AssignedToId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasMany(u => u.AssignedKeyResults)
                    .WithOne(kr => kr.AssignedTo)
                    .HasForeignKey(kr => kr.AssignedToId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasMany(u => u.ProgressUpdates)
                    .WithOne(pu => pu.UpdatedBy)
                    .HasForeignKey(pu => pu.UpdatedById)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasMany(u => u.Comments)
                    .WithOne(c => c.Commenter)
                    .HasForeignKey(c => c.CommenterId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasMany(u => u.Notifications)
                    .WithOne(n => n.Recipient)
                    .HasForeignKey(n => n.RecipientId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // Objective to KeyResults cascade
            modelBuilder.Entity<Objective>(entity =>
            {
                entity.HasMany(o => o.KeyResults)
                    .WithOne(kr => kr.Objective)
                    .HasForeignKey(kr => kr.ObjectiveId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // KeyResult to ProgressUpdates and Comments cascade
            modelBuilder.Entity<KeyResult>(entity =>
            {
                entity.HasMany(kr => kr.ProgressUpdates)
                    .WithOne(pu => pu.KeyResult)
                    .HasForeignKey(pu => pu.KeyResultId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.HasMany(kr => kr.Comments)
                    .WithOne(c => c.KeyResult)
                    .HasForeignKey(c => c.KeyResultId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.Property(kr => kr.TargetValue).HasPrecision(18, 2);
                entity.Property(kr => kr.CurrentValue).HasPrecision(18, 2);
            });

            // ProgressUpdate relationships
            modelBuilder.Entity<ProgressUpdate>(entity =>
            {
                entity.HasOne(pu => pu.ApprovedBy)
                    .WithMany()
                    .HasForeignKey(pu => pu.ApprovedById)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.Property(pu => pu.CurrentValue).HasPrecision(18, 2);
            });

            // AdminProgress configurations
            modelBuilder.Entity<AdminProgress>(entity =>
            {
                entity.HasIndex(e => new { e.AdminId, e.ObjectiveId }).IsUnique();

                entity.HasOne(e => e.Admin)
                    .WithMany()
                    .HasForeignKey(e => e.AdminId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(e => e.Objective)
                    .WithMany()
                    .HasForeignKey(e => e.ObjectiveId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // ManagerTeam relationships and indexes
            modelBuilder.Entity<ManagerTeam>(entity =>
            {
                entity.HasKey(mt => mt.ManagerTeamId);

                entity.HasOne(mt => mt.Manager)
                    .WithMany(u => u.ManagedEmployees)
                    .HasForeignKey(mt => mt.ManagerId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(mt => mt.Employee)
                    .WithMany(u => u.ManagerAssignments)
                    .HasForeignKey(mt => mt.EmployeeId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(mt => mt.AssignedByAdmin)
                    .WithMany(u => u.TeamAssignmentsCreated)
                    .HasForeignKey(mt => mt.AssignedByAdminId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(mt => new { mt.ManagerId, mt.EmployeeId, mt.IsActive })
                    .IsUnique()
                    .HasDatabaseName("IX_ManagerTeam_Unique_Active_Assignment");
            });

            // Seed Departments
            modelBuilder.Entity<Department>().HasData(
                new Department { DepartmentId = 1, Name = "Information Technology", Description = "IT Department", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Department { DepartmentId = 2, Name = "Human Resources", Description = "HR Department", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Department { DepartmentId = 3, Name = "Finance", Description = "Finance Department", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Department { DepartmentId = 4, Name = "Marketing", Description = "Marketing Department", IsActive = true, CreatedAt = DateTime.UtcNow }
            );

            // Seed Designations
            modelBuilder.Entity<Designation>().HasData(
                new Designation { DesignationId = 1, Title = "Software Engineer", Description = "Software Development", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Designation { DesignationId = 2, Title = "Senior Software Engineer", Description = "Senior Software Development", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Designation { DesignationId = 3, Title = "Team Lead", Description = "Team Leadership", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Designation { DesignationId = 4, Title = "Project Manager", Description = "Project Management", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Designation { DesignationId = 5, Title = "HR Executive", Description = "Human Resources", IsActive = true, CreatedAt = DateTime.UtcNow },
                new Designation { DesignationId = 6, Title = "Finance Manager", Description = "Finance Management", IsActive = true, CreatedAt = DateTime.UtcNow }
            );
        }
    }
}
