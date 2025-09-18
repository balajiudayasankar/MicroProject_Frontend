using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IObjectiveRepository
    {
        // Existing methods
        Task<IEnumerable<Objective>> GetAllObjectivesAsync();
        Task<Objective?> GetObjectiveByIdAsync(int id);
        Task<IEnumerable<Objective>> GetObjectivesByCreatorAsync(int creatorId);
        Task<IEnumerable<Objective>> GetObjectivesByAssigneeAsync(int assigneeId);
        Task<Objective> CreateObjectiveAsync(Objective objective);
        Task<Objective> UpdateObjectiveAsync(Objective objective);
        Task<bool> DeleteObjectiveAsync(int id);

        // NEW: Methods for manager completion and admin approval workflow
        Task<IEnumerable<Objective>> GetActiveObjectivesByAssigneeAsync(int assigneeId);
        Task<IEnumerable<Objective>> GetCompletedObjectivesHistoryAsync(int assigneeId);
        Task<IEnumerable<Objective>> GetObjectivesPendingAdminApprovalAsync();
        Task<bool> SubmitObjectiveCompletionAsync(int objectiveId, string completionNotes);
        Task<bool> ApproveObjectiveCompletionAsync(int objectiveId, bool isApproved, string approvalNotes);
    }
}
