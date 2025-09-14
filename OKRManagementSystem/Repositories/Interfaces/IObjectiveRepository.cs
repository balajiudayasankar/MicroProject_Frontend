using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IObjectiveRepository
    {
        Task<IEnumerable<Objective>> GetAllObjectivesAsync();
        Task<Objective?> GetObjectiveByIdAsync(int id);
        Task<IEnumerable<Objective>> GetObjectivesByCreatorAsync(int creatorId);
        Task<IEnumerable<Objective>> GetObjectivesByAssigneeAsync(int assigneeId);
        Task<Objective> CreateObjectiveAsync(Objective objective);
        Task<Objective> UpdateObjectiveAsync(Objective objective);
        Task<bool> DeleteObjectiveAsync(int id);
    }
}
