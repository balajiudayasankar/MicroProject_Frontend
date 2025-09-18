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

        // Existing methods - unchanged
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

        // NEW: Get active objectives for manager (exclude admin-approved completed ones)
        public async Task<IEnumerable<Objective>> GetActiveObjectivesByAssigneeAsync(int assigneeId)
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.AssignedToId == assigneeId && 
                           !(o.IsManagerCompleted && o.IsAdminApproved)) // Exclude admin-approved completed objectives
                .OrderByDescending(o => o.CreatedAt)
                .ToListAsync();
        }

        // NEW: Get completed objectives history for manager
        public async Task<IEnumerable<Objective>> GetCompletedObjectivesHistoryAsync(int assigneeId)
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.AssignedToId == assigneeId && 
                           o.IsManagerCompleted && o.IsAdminApproved) // Only admin-approved completed objectives
                .OrderByDescending(o => o.UpdatedAt)
                .ToListAsync();
        }

        // NEW: Get objectives pending admin approval
        public async Task<IEnumerable<Objective>> GetObjectivesPendingAdminApprovalAsync()
        {
            return await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.IsManagerCompleted && !o.IsAdminApproved) // Manager completed but not admin approved
                .OrderByDescending(o => o.UpdatedAt)
                .ToListAsync();
        }

        // NEW: Submit objective completion by manager
        public async Task<bool> SubmitObjectiveCompletionAsync(int objectiveId, string completionNotes)
        {
            var objective = await _context.Objectives.FindAsync(objectiveId);
            if (objective == null) return false;

            // Validation: Check if all key results are completed
            var keyResults = await _context.KeyResults
                .Where(kr => kr.ObjectiveId == objectiveId)
                .ToListAsync();

            if (keyResults.Any() && !keyResults.All(kr => kr.Status == KRStatus.Completed))
            {
                throw new InvalidOperationException("All key results must be completed before submitting objective for approval.");
            }

            objective.IsManagerCompleted = true;
            objective.UpdatedAt = DateTime.UtcNow;
            // Store completion notes in description or create a notes field
            if (!string.IsNullOrEmpty(completionNotes))
            {
                objective.Description += $"\n\n[Manager Completion Notes: {completionNotes}]";
            }

            await _context.SaveChangesAsync();
            return true;
        }

        // NEW: Approve/reject objective completion by admin
        public async Task<bool> ApproveObjectiveCompletionAsync(int objectiveId, bool isApproved, string approvalNotes)
        {
            var objective = await _context.Objectives.FindAsync(objectiveId);
            if (objective == null) return false;

            if (!objective.IsManagerCompleted)
            {
                throw new InvalidOperationException("Objective must be submitted for completion by manager first.");
            }

            if (isApproved)
            {
                objective.IsAdminApproved = true;
                objective.Status = ObjectiveStatus.Completed;
            }
            else
            {
                // Reset manager completion flag if rejected
                objective.IsManagerCompleted = false;
            }

            objective.UpdatedAt = DateTime.UtcNow;
            
            // Store approval notes
            if (!string.IsNullOrEmpty(approvalNotes))
            {
                objective.Description += $"\n\n[Admin Approval Notes: {approvalNotes}]";
            }

            await _context.SaveChangesAsync();
            return true;
        }
    }
}
