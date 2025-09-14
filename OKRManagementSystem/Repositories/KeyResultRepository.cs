using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class KeyResultRepository : IKeyResultRepository
    {
        private readonly ApplicationDbContext _context;

        public KeyResultRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<KeyResult>> GetAllKeyResultsAsync()
        {
            return await _context.KeyResults
                .Include(kr => kr.Objective)
                .Include(kr => kr.AssignedTo)
                .OrderByDescending(kr => kr.CreatedAt)
                .ToListAsync();
        }

        public async Task<KeyResult?> GetKeyResultByIdAsync(int id)
        {
            return await _context.KeyResults
                .Include(kr => kr.Objective)
                .Include(kr => kr.AssignedTo)
                .Include(kr => kr.ProgressUpdates)
                .ThenInclude(pu => pu.UpdatedBy)
                .Include(kr => kr.Comments)
                .ThenInclude(c => c.Commenter)
                .FirstOrDefaultAsync(kr => kr.KeyResultId == id);
        }

        public async Task<IEnumerable<KeyResult>> GetKeyResultsByObjectiveAsync(int objectiveId)
        {
            return await _context.KeyResults
                .Include(kr => kr.AssignedTo)
                .Include(kr => kr.ProgressUpdates)
                .Where(kr => kr.ObjectiveId == objectiveId)
                .OrderBy(kr => kr.Title)
                .ToListAsync();
        }

        public async Task<IEnumerable<KeyResult>> GetKeyResultsByAssigneeAsync(int assigneeId)
{
    return await _context.KeyResults
        .Include(kr => kr.AssignedTo)  // Include the User navigation property
        .Include(kr => kr.Objective)   // Include Objective if needed
        .ThenInclude(o => o.AssignedTo) // Include Manager info if needed
        .Where(kr => kr.AssignedToId == assigneeId)
        .OrderByDescending(kr => kr.CreatedAt)
        .ToListAsync();
}


        public async Task<KeyResult> CreateKeyResultAsync(KeyResult keyResult)
        {
            keyResult.CreatedAt = DateTime.UtcNow;
            keyResult.UpdatedAt = DateTime.UtcNow;

            _context.KeyResults.Add(keyResult);
            await _context.SaveChangesAsync();
            return keyResult;
        }

        public async Task<KeyResult> UpdateKeyResultAsync(KeyResult keyResult)
        {
            keyResult.UpdatedAt = DateTime.UtcNow;
            _context.KeyResults.Update(keyResult);
            await _context.SaveChangesAsync();
            return keyResult;
        }

        public async Task<bool> DeleteKeyResultAsync(int id)
        {
            var keyResult = await GetKeyResultByIdAsync(id);
            if (keyResult == null) return false;

            _context.KeyResults.Remove(keyResult);
            await _context.SaveChangesAsync();
            return true;
        }
    }
}
