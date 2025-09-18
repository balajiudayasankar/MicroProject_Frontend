// Services/Interfaces/ITeamManagementService.cs
using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface ITeamManagementService
    {
        Task<UserDTO> PromoteEmployeeToManagerAsync(int employeeId, int adminId, string? notes);
        Task<UserDTO> DemoteManagerToEmployeeAsync(int managerId, int adminId, string? reason);
        Task<IEnumerable<ManagerTeamDTO>> AssignEmployeesToManagerAsync(AssignEmployeeToManagerDTO dto, int adminId);
        Task<bool> UnassignEmployeeFromManagerAsync(int managerTeamId, string? reason);
        Task<TeamOverviewDTO> GetTeamOverviewAsync();
        Task<ManagerWithTeamDTO?> GetManagerWithTeamAsync(int managerId);
        Task<IEnumerable<EmployeeBasicDTO>> GetUnassignedEmployeesAsync();
        Task<IEnumerable<ManagerWithTeamDTO>> GetAllManagersWithTeamsAsync();
        Task<IEnumerable<EmployeeBasicDTO>> GetEmployeesByManagerAsync(int managerId);
        Task<IEnumerable<string>> GetManagerNamesByEmployeeAsync(int employeeId);
        Task<bool> ReassignEmployeeAsync(int employeeId, int fromManagerId, int toManagerId, int adminId, string? notes);
    }
}
