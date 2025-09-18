// Repositories/ManagerTeamRepository.cs
using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class ManagerTeamRepository : IManagerTeamRepository
    {
        private readonly ApplicationDbContext _context;

        public ManagerTeamRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<ManagerTeam>> GetAllActiveTeamAssignmentsAsync()
        {
            return await _context.ManagerTeams
                .Include(mt => mt.Manager)
                    .ThenInclude(m => m.Department)
                .Include(mt => mt.Manager)
                    .ThenInclude(m => m.Designation)
                .Include(mt => mt.Employee)
                    .ThenInclude(e => e.Department)
                .Include(mt => mt.Employee)
                    .ThenInclude(e => e.Designation)
                .Include(mt => mt.AssignedByAdmin)
                .Where(mt => mt.IsActive)
                .OrderBy(mt => mt.Manager.FullName)
                .ThenBy(mt => mt.Employee.FullName)
                .ToListAsync();
        }

        public async Task<IEnumerable<ManagerTeam>> GetTeamByManagerIdAsync(int managerId)
        {
            return await _context.ManagerTeams
                .Include(mt => mt.Employee)
                    .ThenInclude(e => e.Department)
                .Include(mt => mt.Employee)
                    .ThenInclude(e => e.Designation)
                .Include(mt => mt.AssignedByAdmin)
                .Where(mt => mt.ManagerId == managerId && mt.IsActive)
                .OrderBy(mt => mt.Employee.FullName)
                .ToListAsync();
        }

        public async Task<IEnumerable<ManagerTeam>> GetManagersByEmployeeIdAsync(int employeeId)
        {
            return await _context.ManagerTeams
                .Include(mt => mt.Manager)
                    .ThenInclude(m => m.Department)
                .Include(mt => mt.Manager)
                    .ThenInclude(m => m.Designation)
                .Include(mt => mt.AssignedByAdmin)
                .Where(mt => mt.EmployeeId == employeeId && mt.IsActive)
                .OrderBy(mt => mt.Manager.FullName)
                .ToListAsync();
        }

        public async Task<ManagerTeam?> GetManagerTeamByIdAsync(int managerTeamId)
        {
            return await _context.ManagerTeams
                .Include(mt => mt.Manager)
                .Include(mt => mt.Employee)
                .Include(mt => mt.AssignedByAdmin)
                .FirstOrDefaultAsync(mt => mt.ManagerTeamId == managerTeamId);
        }

        public async Task<bool> IsEmployeeAssignedToManagerAsync(int managerId, int employeeId)
        {
            return await _context.ManagerTeams
                .AnyAsync(mt => mt.ManagerId == managerId && 
                               mt.EmployeeId == employeeId && 
                               mt.IsActive);
        }

        public async Task<ManagerTeam> CreateTeamAssignmentAsync(ManagerTeam managerTeam)
        {
            managerTeam.CreatedAt = DateTime.UtcNow;
            managerTeam.UpdatedAt = DateTime.UtcNow;
            managerTeam.AssignedDate = DateTime.UtcNow;
            managerTeam.IsActive = true;

            _context.ManagerTeams.Add(managerTeam);
            await _context.SaveChangesAsync();

            return await GetManagerTeamByIdAsync(managerTeam.ManagerTeamId) ?? managerTeam;
        }

        public async Task<ManagerTeam> UpdateTeamAssignmentAsync(ManagerTeam managerTeam)
        {
            managerTeam.UpdatedAt = DateTime.UtcNow;
            _context.ManagerTeams.Update(managerTeam);
            await _context.SaveChangesAsync();

            return await GetManagerTeamByIdAsync(managerTeam.ManagerTeamId) ?? managerTeam;
        }

        public async Task<bool> DeactivateTeamAssignmentAsync(int managerTeamId, string? reason)
        {
            var assignment = await _context.ManagerTeams.FindAsync(managerTeamId);
            if (assignment == null) return false;

            assignment.IsActive = false;
            assignment.UnassignedDate = DateTime.UtcNow;
            assignment.Notes = reason;
            assignment.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();
            return true;
        }

        public async Task<IEnumerable<User>> GetUnassignedEmployeesAsync()
        {
            var assignedEmployeeIds = await _context.ManagerTeams
                .Where(mt => mt.IsActive)
                .Select(mt => mt.EmployeeId)
                .Distinct()
                .ToListAsync();

            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .Where(u => u.Role == Role.Employee && 
                           u.IsActive && 
                           !assignedEmployeeIds.Contains(u.UserId))
                .OrderBy(u => u.FullName)
                .ToListAsync();
        }

        public async Task<IEnumerable<User>> GetManagersWithTeamCountAsync()
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .Include(u => u.ManagedEmployees.Where(mt => mt.IsActive))
                .Where(u => u.Role == Role.Manager && u.IsActive)
                .OrderBy(u => u.FullName)
                .ToListAsync();
        }

        public async Task<int> GetTeamSizeByManagerAsync(int managerId)
        {
            return await _context.ManagerTeams
                .CountAsync(mt => mt.ManagerId == managerId && mt.IsActive);
        }
    }
}
