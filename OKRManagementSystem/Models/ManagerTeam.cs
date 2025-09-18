// Models/ManagerTeam.cs
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public class ManagerTeam
    {
        [Key]
        public int ManagerTeamId { get; set; }

        [Required]
        [ForeignKey("Manager")]
        public int ManagerId { get; set; }
        public virtual User Manager { get; set; } = null!;

        [Required]
        [ForeignKey("Employee")]
        public int EmployeeId { get; set; }
        public virtual User Employee { get; set; } = null!;

        [Required]
        public DateTime AssignedDate { get; set; }

        public DateTime? UnassignedDate { get; set; }

        [Required]
        public bool IsActive { get; set; } = true;

        public string? Notes { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

        [ForeignKey("AssignedBy")]
        public int AssignedByAdminId { get; set; }
        public virtual User AssignedByAdmin { get; set; } = null!;
    }
}
