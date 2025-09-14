using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IProgressUpdateRepository
    {
        Task<IEnumerable<ProgressUpdate>> GetAllProgressUpdatesAsync();
        Task<ProgressUpdate?> GetProgressUpdateByIdAsync(int id);
        Task<IEnumerable<ProgressUpdate>> GetProgressUpdatesByKeyResultAsync(int keyResultId);
        Task<IEnumerable<ProgressUpdate>> GetProgressUpdatesByUserAsync(int userId);
        Task<IEnumerable<ProgressUpdate>> GetPendingApprovalsForManagerAsync(int managerId);
        Task<ProgressUpdate> CreateProgressUpdateAsync(ProgressUpdate progressUpdate);
        Task<ProgressUpdate> UpdateProgressUpdateAsync(ProgressUpdate progressUpdate);
        Task<bool> DeleteProgressUpdateAsync(int id);
    }
}
