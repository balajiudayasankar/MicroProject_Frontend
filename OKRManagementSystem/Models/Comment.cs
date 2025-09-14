using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public class Comment
    {
        [Key]
        public int CommentId { get; set; }
        
        [Required]
        public int KeyResultId { get; set; }
        
        [Required]
        public int CommenterId { get; set; }
        
        [Required]
        [MaxLength(1000)]
        public string CommentText { get; set; } = string.Empty;
        
        public DateTime CommentDate { get; set; } = DateTime.UtcNow;

        // Navigation properties
        [ForeignKey("KeyResultId")]
        public virtual KeyResult KeyResult { get; set; } = null!;
        
        [ForeignKey("CommenterId")]
        public virtual User Commenter { get; set; } = null!;
    }
}
