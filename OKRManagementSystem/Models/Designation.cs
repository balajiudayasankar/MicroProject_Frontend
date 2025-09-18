// Models/Designation.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class Designation
    {
        [Key]
        public int DesignationId { get; set; }
        
        [Required, MaxLength(100)]
        public string Title { get; set; } = string.Empty;
        
        [MaxLength(500)]
        public string? Description { get; set; }
        
        public bool IsActive { get; set; } = true;
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        
        public virtual ICollection<User> Users { get; set; } = new List<User>();
    }
}
