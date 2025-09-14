using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public class Notification
    {
        [Key]
        public int NotificationId { get; set; }
        
        [Required]
        public int RecipientId { get; set; }
        
        [Required]
        [MaxLength(500)]
        public string Message { get; set; } = string.Empty;
        
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        
        public bool IsRead { get; set; } = false;
        
        public int? RelatedEntityId { get; set; }

        // Navigation properties
        [ForeignKey("RecipientId")]
        public virtual User Recipient { get; set; } = null!;
    }
}
