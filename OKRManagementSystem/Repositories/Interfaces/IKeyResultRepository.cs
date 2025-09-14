using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IKeyResultRepository
    {
        Task<IEnumerable<KeyResult>> GetAllKeyResultsAsync();
        Task<KeyResult?> GetKeyResultByIdAsync(int id);
        Task<IEnumerable<KeyResult>> GetKeyResultsByObjectiveAsync(int objectiveId);
        Task<IEnumerable<KeyResult>> GetKeyResultsByAssigneeAsync(int assigneeId);
        Task<KeyResult> CreateKeyResultAsync(KeyResult keyResult);
        Task<KeyResult> UpdateKeyResultAsync(KeyResult keyResult);
        Task<bool> DeleteKeyResultAsync(int id);
    }
}
