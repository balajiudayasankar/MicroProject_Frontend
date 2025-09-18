using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class AdminProgress
    {
        [Key]
        public int AdminProgressId { get; set; }
        
        public int AdminId { get; set; }
        public virtual User Admin { get; set; } = null!;
        
        public int ObjectiveId { get; set; }
        public virtual Objective Objective { get; set; } = null!;
        
        public AdminProgressStatus Status { get; set; } = AdminProgressStatus.Pending;
        public string? Comments { get; set; }
        public DateTime? ApprovalDate { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    }

    public enum AdminProgressStatus
    {
        Pending,
        Approved,
        NeedsRevision
    }
}
