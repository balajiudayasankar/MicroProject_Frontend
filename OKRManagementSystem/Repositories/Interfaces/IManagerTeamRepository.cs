// Repositories/Interfaces/IManagerTeamRepository.cs
using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface IManagerTeamRepository
    {
        Task<IEnumerable<User>> GetTeamMembersAsync(int managerId);
        Task<IEnumerable<User>> GetAvailableEmployeesAsync();
        Task<ManagerTeam> AddEmployeeToTeamAsync(int managerId, int employeeId);
        Task<bool> RemoveEmployeeFromTeamAsync(int managerId, int employeeId);
        Task<bool> IsEmployeeInTeamAsync(int managerId, int employeeId);
    }
}