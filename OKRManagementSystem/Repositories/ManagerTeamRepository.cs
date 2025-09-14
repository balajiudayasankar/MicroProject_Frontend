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

        public async Task<IEnumerable<User>> GetTeamMembersAsync(int managerId)
        {
            return await _context.ManagerTeams
                .Where(mt => mt.ManagerId == managerId && mt.IsActive)
                .Include(mt => mt.Employee)
                .Select(mt => mt.Employee)
                .ToListAsync();
        }

        public async Task<IEnumerable<User>> GetAvailableEmployeesAsync()
        {
            var assignedEmployeeIds = await _context.ManagerTeams
                .Where(mt => mt.IsActive)
                .Select(mt => mt.EmployeeId)
                .ToListAsync();

            return await _context.Users
                .Where(u => u.Role == Role.Employee && u.IsActive && !assignedEmployeeIds.Contains(u.UserId))
                .ToListAsync();
        }

        public async Task<ManagerTeam> AddEmployeeToTeamAsync(int managerId, int employeeId)
        {
            var existingAssignment = await _context.ManagerTeams
                .FirstOrDefaultAsync(mt => mt.ManagerId == managerId && mt.EmployeeId == employeeId);

            if (existingAssignment != null)
            {
                existingAssignment.IsActive = true;
                await _context.SaveChangesAsync();
                return existingAssignment;
            }

            var managerTeam = new ManagerTeam
            {
                ManagerId = managerId,
                EmployeeId = employeeId,
                IsActive = true
            };

            _context.ManagerTeams.Add(managerTeam);
            await _context.SaveChangesAsync();
            return managerTeam;
        }

        public async Task<bool> RemoveEmployeeFromTeamAsync(int managerId, int employeeId)
        {
            var managerTeam = await _context.ManagerTeams
                .FirstOrDefaultAsync(mt => mt.ManagerId == managerId && mt.EmployeeId == employeeId && mt.IsActive);

            if (managerTeam == null) return false;

            managerTeam.IsActive = false;
            await _context.SaveChangesAsync();
            return true;
        }

        public async Task<bool> IsEmployeeInTeamAsync(int managerId, int employeeId)
        {
            return await _context.ManagerTeams
                .AnyAsync(mt => mt.ManagerId == managerId && mt.EmployeeId == employeeId && mt.IsActive);
        }
    }
}