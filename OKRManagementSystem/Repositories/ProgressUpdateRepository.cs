using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class ProgressUpdateRepository : IProgressUpdateRepository
    {
        private readonly ApplicationDbContext _context;

        public ProgressUpdateRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<ProgressUpdate>> GetAllProgressUpdatesAsync()
        {
            return await _context.ProgressUpdates
                .Include(pu => pu.KeyResult)
                .Include(pu => pu.UpdatedBy)
                .Include(pu => pu.ApprovedBy)
                .OrderByDescending(pu => pu.UpdateDate)
                .ToListAsync();
        }

        public async Task<ProgressUpdate?> GetProgressUpdateByIdAsync(int id)
        {
            return await _context.ProgressUpdates
                .Include(pu => pu.UpdatedBy)
                .Include(pu => pu.ApprovedBy)
                .Include(pu => pu.KeyResult)
                    .ThenInclude(kr => kr.AssignedTo)
                .Include(pu => pu.KeyResult)
                    .ThenInclude(kr => kr.Objective)
                        .ThenInclude(o => o.AssignedTo)
                .FirstOrDefaultAsync(pu => pu.ProgressUpdateId == id);
        }

        public async Task<IEnumerable<ProgressUpdate>> GetProgressUpdatesByKeyResultAsync(int keyResultId)
        {
            return await _context.ProgressUpdates
                .Include(pu => pu.UpdatedBy)
                .Include(pu => pu.ApprovedBy)
                .Where(pu => pu.KeyResultId == keyResultId)
                .OrderByDescending(pu => pu.UpdateDate)
                .ToListAsync();
        }

       public async Task<IEnumerable<ProgressUpdate>> GetProgressUpdatesByUserAsync(int userId)
        {
            return await _context.ProgressUpdates
                .Include(pu => pu.UpdatedBy)
                .Include(pu => pu.ApprovedBy)
                .Include(pu => pu.KeyResult)
                    .ThenInclude(kr => kr.AssignedTo)
                .Where(pu => pu.UpdatedById == userId)
                .OrderByDescending(pu => pu.UpdateDate)
                .ToListAsync();
        }


         public async Task<IEnumerable<ProgressUpdate>> GetPendingApprovalsForManagerAsync(int managerId)
        {
            return await _context.ProgressUpdates
                .Include(pu => pu.UpdatedBy)
                .Include(pu => pu.KeyResult)
                    .ThenInclude(kr => kr.Objective)
                        .ThenInclude(o => o.AssignedTo)
                .Where(pu => pu.Status == UpdateStatus.Pending && 
                           pu.KeyResult.Objective.AssignedToId == managerId)
                .OrderByDescending(pu => pu.UpdateDate)
                .ToListAsync();
        }

        public async Task<ProgressUpdate> CreateProgressUpdateAsync(ProgressUpdate progressUpdate)
        {
            // Set default values
            progressUpdate.UpdateDate = DateTime.UtcNow;
            progressUpdate.Status = UpdateStatus.Pending;
            
            _context.ProgressUpdates.Add(progressUpdate);
            await _context.SaveChangesAsync();
            
            // Return with navigation properties loaded
            return await GetProgressUpdateByIdAsync(progressUpdate.ProgressUpdateId) ?? progressUpdate;
        }

        public async Task<ProgressUpdate> UpdateProgressUpdateAsync(ProgressUpdate progressUpdate)
        {
            _context.ProgressUpdates.Update(progressUpdate);
            await _context.SaveChangesAsync();
            return await GetProgressUpdateByIdAsync(progressUpdate.ProgressUpdateId) ?? progressUpdate;
        }

        public async Task<bool> DeleteProgressUpdateAsync(int id)
        {
            var progressUpdate = await _context.ProgressUpdates.FindAsync(id);
            if (progressUpdate == null) return false;

            _context.ProgressUpdates.Remove(progressUpdate);
            await _context.SaveChangesAsync();
            return true;
        }
    }
}
