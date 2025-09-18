using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public enum TargetType
    {
        Number = 1,
        Percentage = 2
    }

    public enum KRStatus
    {
        NotStarted = 1,
        InProgress = 2,
        Completed = 3
    }
    public enum Priority
    {
        Low = 1,
        Medium = 2,
        High = 3,
        Critical = 4
    }
    public class KeyResult
    {
        [Key]
        public int KeyResultId { get; set; }

        [Required]
        public int ObjectiveId { get; set; }

        [Required]
        [MaxLength(200)]
        public string Title { get; set; } = string.Empty;
        public Priority Priority { get; set; } = Priority.Medium;
        [Required]
        public TargetType TargetType { get; set; }

        [Required]
        public double TargetValue { get; set; }

        public double CurrentValue { get; set; } = 0;

        [Required]
        public int AssignedToId { get; set; }

        public KRStatus Status { get; set; } = KRStatus.NotStarted;

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

        // Navigation properties
        [ForeignKey("ObjectiveId")]
        public virtual Objective Objective { get; set; } = null!;

        [ForeignKey("AssignedToId")]
        public virtual User AssignedTo { get; set; } = null!;

        public virtual ICollection<ProgressUpdate> ProgressUpdates { get; set; } = new List<ProgressUpdate>();
        public virtual ICollection<Comment> Comments { get; set; } = new List<Comment>();
    }
}
