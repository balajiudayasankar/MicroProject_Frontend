using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public enum UpdateStatus
    {
        Pending = 1,
        Approved = 2,
        Rejected = 3
    }

    public class ProgressUpdate
    {
        [Key]
        public int ProgressUpdateId { get; set; }
        
        [Required]
        public int KeyResultId { get; set; }
        
        [Required]
        public int UpdatedById { get; set; }
        
        [Required]
        public DateTime UpdateDate { get; set; }
        
        [Required]
        public double CurrentValue { get; set; }
        
        [MaxLength(500)]
        public string Comments { get; set; } = string.Empty;
        
        public UpdateStatus Status { get; set; } = UpdateStatus.Pending;
        
        public int? ApprovedById { get; set; }
        
        public DateTime? ApprovalDate { get; set; }

        // Navigation properties
        [ForeignKey("KeyResultId")]
        public virtual KeyResult KeyResult { get; set; } = null!;
        
        [ForeignKey("UpdatedById")]
        public virtual User UpdatedBy { get; set; } = null!;
        
        [ForeignKey("ApprovedById")]
        public virtual User? ApprovedBy { get; set; }
    }
}
