namespace OKRManagementSystem.DTOs
{
    public class AdminProgressDTO
    {
        public int AdminProgressId { get; set; }
        public int ObjectiveId { get; set; }
        public string ObjectiveTitle { get; set; } = string.Empty;
        public string ManagerName { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public string? Comments { get; set; }
        public DateTime? ApprovalDate { get; set; }
        public DateTime CreatedAt { get; set; }
        public double CompletionPercentage { get; set; }
    }

    public class ApproveObjectiveDTO
    {
        public string? Comments { get; set; }
    }
}