using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class User
    {
        [Key]
        public int UserId { get; set; }

        [Required, MaxLength(100)]
        public string FullName { get; set; } = string.Empty;

        [Required, EmailAddress]
        public string Email { get; set; } = string.Empty;

        [Required]
        public string PasswordHash { get; set; } = string.Empty;

        public Role Role { get; set; } = Role.Employee;
        public bool IsActive { get; set; } = true;
        public bool IsTemporaryPassword { get; set; } = false; // New field

        // New fields
        public int? DepartmentId { get; set; }
        public virtual Department? Department { get; set; }

        public int? DesignationId { get; set; }
        public virtual Designation? Designation { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

        // Navigation properties
        public virtual ICollection<Objective> CreatedObjectives { get; set; } = new List<Objective>();
        public virtual ICollection<Objective> AssignedObjectives { get; set; } = new List<Objective>();
        public virtual ICollection<KeyResult> AssignedKeyResults { get; set; } = new List<KeyResult>();
        public virtual ICollection<ProgressUpdate> ProgressUpdates { get; set; } = new List<ProgressUpdate>();
        public virtual ICollection<Comment> Comments { get; set; } = new List<Comment>();
        public virtual ICollection<Notification> Notifications { get; set; } = new List<Notification>();
        // Navigation properties for manager-employee relationships
        public virtual ICollection<ManagerTeam> ManagedEmployees { get; set; } = new List<ManagerTeam>();
        public virtual ICollection<ManagerTeam> ManagerAssignments { get; set; } = new List<ManagerTeam>();
        
        // Navigation for admin assignments
        public virtual ICollection<ManagerTeam> TeamAssignmentsCreated { get; set; } = new List<ManagerTeam>();
    }
}
