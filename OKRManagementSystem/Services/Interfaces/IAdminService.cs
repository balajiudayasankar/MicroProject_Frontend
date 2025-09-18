using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IAdminService
    {
        // Existing methods - unchanged
        Task<IEnumerable<UserDTO>> GetAllUsersAsync();
        Task<UserDTO?> GetUserByIdAsync(int id);
        Task<UserDTO> CreateUserAsync(CreateUserDTO createUserDto);
        Task<UserDTO?> UpdateUserAsync(int id, UpdateUserDTO updateUserDto);
        Task<bool> DeleteUserAsync(int id);
        Task<IEnumerable<ObjectiveDTO>> GetAllObjectivesAsync();
        Task<ObjectiveDTO> CreateObjectiveAsync(CreateObjectiveDTO createObjectiveDto, int adminId);
        Task<ObjectiveDTO?> UpdateObjectiveAsync(int id, UpdateObjectiveDTO updateObjectiveDto);
        Task<bool> DeleteObjectiveAsync(int id);
        Task<byte[]> GenerateReportAsync();
        Task<bool> ApproveObjectiveAsync(int adminId, int objectiveId, string? comments);
        Task<bool> RequestObjectiveRevisionAsync(int adminId, int objectiveId, string? comments);
        Task<IEnumerable<AdminProgressDTO>> GetPendingObjectivesForApprovalAsync(int adminId);
        Task<IEnumerable<HistoryItemDTO>> GetAdminHistoryAsync(int adminId);
        Task<IEnumerable<ObjectiveDTO>> SearchObjectivesAsync(string query);
        Task<byte[]> GenerateFilteredReportAsync(DateTime? startDate = null, DateTime? endDate = null);
        Task<IEnumerable<ObjectiveDTO>> GetFilteredObjectivesAsync(
            DateTime? startDate, DateTime? endDate, string? searchTitle, string? status, int page, int pageSize);
        Task<int> GetFilteredObjectivesCountAsync(
            DateTime? startDate, DateTime? endDate, string? searchTitle, string? status);

        // NEW: Manager completion approval workflow methods
        Task<IEnumerable<ObjectiveDTO>> GetObjectivesPendingManagerCompletionApprovalAsync();
        Task<bool> ApproveManagerObjectiveCompletionAsync(int objectiveId, int adminId, bool isApproved, string approvalNotes);
        Task<IEnumerable<ObjectiveDTO>> GetCompletedObjectivesForAdminAsync(int adminId);
        
        // NEW: Enhanced progress tracking methods
        Task<bool> ApproveProgressUpdateWithObjectiveImpactAsync(int progressUpdateId, int adminId, string? comments);
        Task<IEnumerable<ObjectiveDTO>> GetObjectivesRequiringAdminProgressApprovalAsync(int adminId);
    }
}
