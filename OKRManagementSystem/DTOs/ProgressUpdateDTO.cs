namespace OKRManagementSystem.DTOs
{
    public class ProgressUpdateDTO
    {
        public int ProgressUpdateId { get; set; }
        public int KeyResultId { get; set; }
        public string UpdatedBy { get; set; } = string.Empty;
        public DateTime UpdateDate { get; set; }
        public double CurrentValue { get; set; }
        public string Comments { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public string? ApprovedBy { get; set; }
        public DateTime? ApprovalDate { get; set; }
    }

    public class CreateProgressUpdateDTO
    {
        public int KeyResultId { get; set; }
        public double CurrentValue { get; set; }
        public string Comments { get; set; } = string.Empty;
    }

    public class ApprovalDTO
    {
        public int ProgressUpdateId { get; set; }
        public bool IsApproved { get; set; }
        public string? Comments { get; set; }
    }
}
