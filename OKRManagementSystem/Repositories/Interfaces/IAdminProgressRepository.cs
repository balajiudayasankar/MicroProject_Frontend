using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IAdminProgressRepository
    {
        Task<IEnumerable<AdminProgress>> GetPendingObjectivesForAdminAsync(int adminId);
        Task<AdminProgress> CreateAdminProgressAsync(AdminProgress adminProgress);
        Task<AdminProgress> UpdateAdminProgressAsync(AdminProgress adminProgress);
        Task<AdminProgress?> GetAdminProgressByObjectiveAsync(int adminId, int objectiveId);
    }
}