using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IManagerService
    {
        // Existing methods - unchanged
        Task<IEnumerable<ObjectiveDTO>> GetAssignedObjectivesAsync(int managerId);
        Task<IEnumerable<KeyResultDTO>> CreateKeyResultsAsync(int objectiveId, List<CreateKeyResultDTO> createKeyResultDtos);
        Task<KeyResultDTO?> UpdateKeyResultAsync(int id, UpdateKeyResultDTO updateKeyResultDto);
        Task<bool> DeleteKeyResultAsync(int id);
        Task<IEnumerable<ProgressUpdateDTO>> GetPendingApprovalsAsync(int managerId);
        Task<ProgressUpdateDTO?> ApproveProgressUpdateAsync(int progressUpdateId, int managerId, string? comments = null);
        Task<ProgressUpdateDTO?> RejectProgressUpdateAsync(int progressUpdateId, int managerId, string? comments = null);
        Task<bool> AddCommentAsync(int keyResultId, int managerId, string commentText);
        Task<IEnumerable<KeyResultDTO>> GetTeamKeyResultsAsync(int managerId);
        Task<IEnumerable<UserDTO>> GetMyTeamAsync(int managerId);
        Task<IEnumerable<UserDTO>> GetAvailableEmployeesAsync();
        Task<bool> AddEmployeeToTeamAsync(int managerId, int employeeId);
        Task<bool> RemoveEmployeeFromTeamAsync(int managerId, int employeeId);

        // NEW: Methods for objective completion and history
        Task<bool> SubmitObjectiveCompletionAsync(int objectiveId, int managerId, string completionNotes);
        Task<IEnumerable<ObjectiveDTO>> GetObjectiveHistoryAsync(int managerId);
        Task<IEnumerable<ObjectiveDTO>> GetActiveObjectivesAsync(int managerId);
    }
}
