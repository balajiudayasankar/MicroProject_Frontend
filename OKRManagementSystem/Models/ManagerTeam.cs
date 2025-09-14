// Add this to your Models folder: ManagerTeam.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class ManagerTeam
    {
        [Key]
        public int ManagerTeamId { get; set; }
        
        public int ManagerId { get; set; }
        public virtual User Manager { get; set; } = null!;
        
        public int EmployeeId { get; set; }
        public virtual User Employee { get; set; } = null!;
        
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public bool IsActive { get; set; } = true;
    }
}
