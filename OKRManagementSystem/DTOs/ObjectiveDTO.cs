namespace OKRManagementSystem.DTOs
{
    public class ObjectiveDTO
    {
        public int ObjectiveId { get; set; }
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public string Priority { get; set; } = string.Empty;
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public string CreatedBy { get; set; } = string.Empty;
        public string AssignedTo { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;

        // NEW: Manager completion and admin approval flags
        public bool IsManagerCompleted { get; set; }
        public bool IsAdminApproved { get; set; }

        public DateTime CreatedAt { get; set; }
        public List<KeyResultDTO> KeyResults { get; set; } = new();
        public int CompletedKeyResults { get; set; }
        public int InProgressKeyResults { get; set; }
        public int TotalKeyResults { get; set; }
        public double OverallProgress { get; set; }
    }

    public class CreateObjectiveDTO
    {
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public string Priority { get; set; } = "Medium";
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public int AssignedToId { get; set; }
    }

    public class UpdateObjectiveDTO
    {
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public string Status { get; set; } = string.Empty;
    }

    // NEW: DTO for manager objective completion submission
    public class SubmitObjectiveCompletionDTO
    {
        public int ObjectiveId { get; set; }
        public string CompletionNotes { get; set; } = string.Empty;
    }

    // NEW: DTO for admin objective approval
    public class ObjectiveApprovalDTO
    {
        public int ObjectiveId { get; set; }
        public bool IsApproved { get; set; }
        public string ApprovalNotes { get; set; } = string.Empty;
    }
}
