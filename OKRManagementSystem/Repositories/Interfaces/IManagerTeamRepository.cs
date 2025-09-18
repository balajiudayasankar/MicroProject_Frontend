// Repositories/Interfaces/IManagerTeamRepository.cs
using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IManagerTeamRepository
    {
        Task<IEnumerable<ManagerTeam>> GetAllActiveTeamAssignmentsAsync();
        Task<IEnumerable<ManagerTeam>> GetTeamByManagerIdAsync(int managerId);
        Task<IEnumerable<ManagerTeam>> GetManagersByEmployeeIdAsync(int employeeId);
        Task<ManagerTeam?> GetManagerTeamByIdAsync(int managerTeamId);
        Task<bool> IsEmployeeAssignedToManagerAsync(int managerId, int employeeId);
        Task<ManagerTeam> CreateTeamAssignmentAsync(ManagerTeam managerTeam);
        Task<ManagerTeam> UpdateTeamAssignmentAsync(ManagerTeam managerTeam);
        Task<bool> DeactivateTeamAssignmentAsync(int managerTeamId, string? reason);
        Task<IEnumerable<User>> GetUnassignedEmployeesAsync();
        Task<IEnumerable<User>> GetManagersWithTeamCountAsync();
        Task<int> GetTeamSizeByManagerAsync(int managerId);
    }
}
