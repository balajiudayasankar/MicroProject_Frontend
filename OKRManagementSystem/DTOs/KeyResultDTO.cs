namespace OKRManagementSystem.DTOs
{
    public class KeyResultDTO
    {
        public int KeyResultId { get; set; }
        public int ObjectiveId { get; set; }
        public string Title { get; set; } = string.Empty;
        public string TargetType { get; set; } = string.Empty;
        public double TargetValue { get; set; }
        public double CurrentValue { get; set; }
        public string AssignedTo { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
        public double ProgressPercentage => TargetValue > 0 ? (CurrentValue / TargetValue) * 100 : 0;
    }

    public class CreateKeyResultDTO
    {
        public int ObjectiveId { get; set; }
        public string Title { get; set; } = string.Empty;
        public string TargetType { get; set; } = string.Empty;
        public double TargetValue { get; set; }
        public string Priority { get; set; } = "Medium";
        public int AssignedToId { get; set; }
    }

    public class UpdateKeyResultDTO
    {
        public string Title { get; set; } = string.Empty;
        public double TargetValue { get; set; }
        public double CurrentValue { get; set; }
        public string Status { get; set; } = string.Empty;
    }
}
