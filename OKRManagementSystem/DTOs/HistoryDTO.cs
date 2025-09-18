namespace OKRManagementSystem.DTOs
{
    public class HistoryItemDTO
    {
        public int Id { get; set; }
        public string Type { get; set; } = string.Empty; // "Objective" or "KeyResult"
        public string Title { get; set; } = string.Empty;
        public string Priority { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public DateTime CompletedDate { get; set; }
        public string CompletedBy { get; set; } = string.Empty;
        public double CompletionPercentage { get; set; }
    }
}