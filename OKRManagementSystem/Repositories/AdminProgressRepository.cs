using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class AdminProgressRepository : IAdminProgressRepository
    {
        private readonly ApplicationDbContext _context;

        public AdminProgressRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<AdminProgress>> GetPendingObjectivesForAdminAsync(int adminId)
        {
            return await _context.AdminProgresses
                .Include(ap => ap.Objective)
                    .ThenInclude(o => o.AssignedTo)
                .Include(ap => ap.Objective)
                    .ThenInclude(o => o.KeyResults)
                .Where(ap => ap.AdminId == adminId && ap.Status == AdminProgressStatus.Pending)
                .OrderByDescending(ap => ap.CreatedAt)
                .ToListAsync();
        }

        public async Task<AdminProgress> CreateAdminProgressAsync(AdminProgress adminProgress)
        {
            _context.AdminProgresses.Add(adminProgress);
            await _context.SaveChangesAsync();
            return adminProgress;
        }

        public async Task<AdminProgress> UpdateAdminProgressAsync(AdminProgress adminProgress)
        {
            _context.AdminProgresses.Update(adminProgress);
            await _context.SaveChangesAsync();
            return adminProgress;
        }

        public async Task<AdminProgress?> GetAdminProgressByObjectiveAsync(int adminId, int objectiveId)
        {
            return await _context.AdminProgresses
                .Include(ap => ap.Objective)
                    .ThenInclude(o => o.AssignedTo)
                .FirstOrDefaultAsync(ap => ap.AdminId == adminId && ap.ObjectiveId == objectiveId);
        }
    }
}