using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class ObjectiveRepository : IObjectiveRepository
    {
        private readonly ApplicationDbContext _context;

        public ObjectiveRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Objective>> GetAllObjectivesAsync()
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .OrderByDescending(o => o.CreatedAt)
                .ToListAsync();
        }

        public async Task<Objective?> GetObjectiveByIdAsync(int id)
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .FirstOrDefaultAsync(o => o.ObjectiveId == id);
        }

        public async Task<IEnumerable<Objective>> GetObjectivesByCreatorAsync(int creatorId)
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .Where(o => o.CreatedById == creatorId)
                .OrderByDescending(o => o.CreatedAt)
                .ToListAsync();
        }

        public async Task<IEnumerable<Objective>> GetObjectivesByAssigneeAsync(int assigneeId)
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.AssignedToId == assigneeId)
                .OrderByDescending(o => o.CreatedAt)
                .ToListAsync();
        }

        public async Task<Objective> CreateObjectiveAsync(Objective objective)
        {
            objective.CreatedAt = DateTime.UtcNow;
            objective.UpdatedAt = DateTime.UtcNow;

            _context.Objectives.Add(objective);
            await _context.SaveChangesAsync();
            return objective;
        }

        public async Task<Objective> UpdateObjectiveAsync(Objective objective)
        {
            objective.UpdatedAt = DateTime.UtcNow;
            _context.Objectives.Update(objective);
            await _context.SaveChangesAsync();
            return objective;
        }

        public async Task<bool> DeleteObjectiveAsync(int id)
        {
            var objective = await GetObjectiveByIdAsync(id);
            if (objective == null) return false;

            _context.Objectives.Remove(objective);
            await _context.SaveChangesAsync();
            return true;
        }
    }
}
