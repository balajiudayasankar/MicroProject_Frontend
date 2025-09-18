using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class Department
    {
        [Key]
        public int DepartmentId { get; set; }
        
        [Required, MaxLength(100)]
        public string Name { get; set; } = string.Empty;
        
        [MaxLength(500)]
        public string? Description { get; set; }
        
        public bool IsActive { get; set; } = true;
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        
        public virtual ICollection<User> Users { get; set; } = new List<User>();
    }
}
