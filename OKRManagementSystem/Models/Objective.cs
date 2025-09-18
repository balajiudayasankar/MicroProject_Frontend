using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace OKRManagementSystem.Models
{
    public enum ObjectiveStatus
    {
        Planned = 1,
        Active = 2,
        Completed = 3,
        Archived = 4
    }

    public class Objective
    {
        [Key]
        public int ObjectiveId { get; set; }

        [Required]
        [MaxLength(200)]
        public string Title { get; set; } = string.Empty;

        [MaxLength(1000)]
        public string Description { get; set; } = string.Empty;

        [Required]
        public DateTime StartDate { get; set; }

        [Required]
        public DateTime EndDate { get; set; }

        [Required]
        public int CreatedById { get; set; }

        [Required]
        public int AssignedToId { get; set; }

        public ObjectiveStatus Status { get; set; } = ObjectiveStatus.Planned;

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
        public Priority Priority { get; set; } = Priority.Medium;
        // Navigation properties
        [ForeignKey("CreatedById")]
        public virtual User CreatedBy { get; set; } = null!;

        [ForeignKey("AssignedToId")]
        public virtual User AssignedTo { get; set; } = null!;

        public virtual ICollection<KeyResult> KeyResults { get; set; } = new List<KeyResult>();
        /// <summary>
    /// Flag set to true when the manager marks objective as completed.
    /// </summary>
    public bool IsManagerCompleted { get; set; } = false;

    /// <summary>
    /// Flag set to true when admin approves manager's completion.
    /// </summary>
    public bool IsAdminApproved { get; set; } = false;

    }
}
