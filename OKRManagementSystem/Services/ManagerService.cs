using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Services
{
    public class ManagerService : IManagerService
    {
        private readonly IObjectiveRepository _objectiveRepository;
        private readonly IKeyResultRepository _keyResultRepository;
        private readonly IProgressUpdateRepository _progressUpdateRepository;
        private readonly INotificationService _notificationService;
        private readonly IManagerTeamRepository _managerTeamRepository;
        private readonly IUserRepository _userRepository;

        public ManagerService(
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            INotificationService notificationService,
            IManagerTeamRepository managerTeamRepository,
            IUserRepository userRepository)
        {
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _notificationService = notificationService;
            _managerTeamRepository = managerTeamRepository;
            _userRepository = userRepository;
        }

        // UPDATED: Now returns only active objectives (excluding admin-approved completed ones)
        public async Task<IEnumerable<ObjectiveDTO>> GetAssignedObjectivesAsync(int managerId)
        {
            var objectives = await _objectiveRepository.GetActiveObjectivesByAssigneeAsync(managerId);
            return objectives.Select(MapToObjectiveDTO);
        }

        // NEW: Get active objectives only
        public async Task<IEnumerable<ObjectiveDTO>> GetActiveObjectivesAsync(int managerId)
        {
            var objectives = await _objectiveRepository.GetActiveObjectivesByAssigneeAsync(managerId);
            return objectives.Select(MapToObjectiveDTO);
        }

        // NEW: Submit objective completion for admin approval
        public async Task<bool> SubmitObjectiveCompletionAsync(int objectiveId, int managerId, string completionNotes)
        {
            // Validation: Check if user is assigned to this objective
            var objective = await _objectiveRepository.GetObjectiveByIdAsync(objectiveId);
            if (objective == null)
            {
                throw new ArgumentException("Objective not found.");
            }

            if (objective.AssignedToId != managerId)
            {
                throw new UnauthorizedAccessException("You are not authorized to complete this objective.");
            }

            if (objective.IsManagerCompleted)
            {
                throw new InvalidOperationException("Objective completion has already been submitted.");
            }

            if (objective.IsAdminApproved)
            {
                throw new InvalidOperationException("Objective has already been approved and completed.");
            }

            try
            {
                var success = await _objectiveRepository.SubmitObjectiveCompletionAsync(objectiveId, completionNotes);

                if (success)
                {
                    // Send notification to admin about pending approval
                    await _notificationService.NotifyObjectiveCompletionSubmittedAsync(objectiveId, managerId);
                }

                return success;
            }
            catch (InvalidOperationException)
            {
                throw; // Re-throw validation exceptions
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException($"Failed to submit objective completion: {ex.Message}");
            }
        }

        // NEW: Get completed objectives history
        public async Task<IEnumerable<ObjectiveDTO>> GetObjectiveHistoryAsync(int managerId)
        {
            var completedObjectives = await _objectiveRepository.GetCompletedObjectivesHistoryAsync(managerId);
            return completedObjectives.Select(MapToObjectiveDTO);
        }

        // EXISTING METHODS - unchanged
        public async Task<IEnumerable<UserDTO>> GetMyTeamAsync(int managerId)
        {
            var teamAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(managerId);
            return teamAssignments.Select(ta => new UserDTO
            {
                UserId = ta.Employee.UserId,
                FullName = ta.Employee.FullName,
                Email = ta.Employee.Email,
                Role = ta.Employee.Role.ToString(),
                IsActive = ta.Employee.IsActive,
                DepartmentName = ta.Employee.Department?.Name,
                DesignationTitle = ta.Employee.Designation?.Title,
                CreatedAt = ta.Employee.CreatedAt
            });
        }

        public async Task<IEnumerable<UserDTO>> GetAvailableEmployeesAsync()
        {
            var availableEmployees = await _managerTeamRepository.GetUnassignedEmployeesAsync();
            return availableEmployees.Select(user => new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                DepartmentName = user.Department?.Name,
                DesignationTitle = user.Designation?.Title,
                CreatedAt = user.CreatedAt
            });
        }

        public async Task<bool> AddEmployeeToTeamAsync(int managerId, int employeeId)
        {
            var employee = await _userRepository.GetUserByIdAsync(employeeId);
            if (employee == null || employee.Role != Role.Employee || !employee.IsActive)
            {
                throw new ArgumentException("Invalid employee");
            }

            var isAlreadyInTeam = await _managerTeamRepository.IsEmployeeAssignedToManagerAsync(managerId, employeeId);
            if (isAlreadyInTeam)
            {
                throw new ArgumentException("Employee is already in your team");
            }

            var managerTeam = new ManagerTeam
            {
                ManagerId = managerId,
                EmployeeId = employeeId,
                AssignedByAdminId = managerId,
                Notes = "Added by manager"
            };

            await _managerTeamRepository.CreateTeamAssignmentAsync(managerTeam);
            return true;
        }

        public async Task<bool> RemoveEmployeeFromTeamAsync(int managerId, int employeeId)
        {
            var teamAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(managerId);
            var assignment = teamAssignments.FirstOrDefault(ta => ta.EmployeeId == employeeId && ta.IsActive);

            if (assignment == null)
                return false;

            return await _managerTeamRepository.DeactivateTeamAssignmentAsync(assignment.ManagerTeamId, "Removed by manager");
        }

        public async Task<IEnumerable<KeyResultDTO>> CreateKeyResultsAsync(int objectiveId, List<CreateKeyResultDTO> createKeyResultDtos)
        {
            var results = new List<KeyResultDTO>();

            foreach (var dto in createKeyResultDtos)
            {
                if (!Enum.TryParse<TargetType>(dto.TargetType, true, out var targetType))
                {
                    throw new ArgumentException($"Invalid target type: {dto.TargetType}");
                }

                if (!Enum.TryParse<OKRManagementSystem.Models.Priority>(dto.Priority, true, out var priority))
                {
                    priority = Priority.Medium;
                }

                var keyResult = new KeyResult
                {
                    ObjectiveId = objectiveId,
                    Title = dto.Title,
                    TargetType = targetType,
                    TargetValue = dto.TargetValue,
                    AssignedToId = dto.AssignedToId,
                    Priority = priority,
                    Status = KRStatus.NotStarted
                };

                var created = await _keyResultRepository.CreateKeyResultAsync(keyResult);
                await _notificationService.NotifyKeyResultAssignmentAsync(created.KeyResultId, created.AssignedToId);
                results.Add(MapToKeyResultDTO(created));
            }

            return results;
        }

        public async Task<KeyResultDTO?> UpdateKeyResultAsync(int id, UpdateKeyResultDTO updateKeyResultDto)
        {
            var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(id);
            if (keyResult == null) return null;

            if (!Enum.TryParse<KRStatus>(updateKeyResultDto.Status, true, out var status))
            {
                throw new ArgumentException("Invalid status specified");
            }

            keyResult.Title = updateKeyResultDto.Title;
            keyResult.TargetValue = updateKeyResultDto.TargetValue;
            keyResult.CurrentValue = updateKeyResultDto.CurrentValue;
            keyResult.Status = status;

            var updated = await _keyResultRepository.UpdateKeyResultAsync(keyResult);
            return MapToKeyResultDTO(updated);
        }

        public async Task<bool> DeleteKeyResultAsync(int id)
        {
            return await _keyResultRepository.DeleteKeyResultAsync(id);
        }

        public async Task<IEnumerable<ProgressUpdateDTO>> GetPendingApprovalsAsync(int managerId)
        {
            var pendingUpdates = await _progressUpdateRepository.GetPendingApprovalsForManagerAsync(managerId);
            return pendingUpdates.Select(MapToProgressUpdateDTO);
        }

        // ENHANCED: Progress approval now updates objective progress
        public async Task<ProgressUpdateDTO?> ApproveProgressUpdateAsync(int progressUpdateId, int managerId, string? comments = null)
        {
            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null) return null;

            var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(progressUpdate.KeyResultId);
            if (keyResult == null) return null;

            var allUpdatesForKR = await _progressUpdateRepository.GetProgressUpdatesByKeyResultAsync(progressUpdate.KeyResultId);
            var approvedUpdates = allUpdatesForKR.Where(pu => pu.Status == UpdateStatus.Approved);
            var totalApprovedValue = approvedUpdates.Sum(pu => pu.CurrentValue);

            var newTotalValue = totalApprovedValue + progressUpdate.CurrentValue;
            if (newTotalValue > keyResult.TargetValue)
            {
                throw new InvalidOperationException($"Approving this update would exceed the target value. Current approved: {totalApprovedValue}, Target: {keyResult.TargetValue}, Attempting to add: {progressUpdate.CurrentValue}");
            }

            progressUpdate.Status = UpdateStatus.Approved;
            progressUpdate.ApprovedById = managerId;
            progressUpdate.ApprovalDate = DateTime.UtcNow;
            if (!string.IsNullOrEmpty(comments))
            {
                progressUpdate.Comments = comments;
            }

            keyResult.CurrentValue = newTotalValue;

            if (keyResult.CurrentValue >= keyResult.TargetValue)
            {
                keyResult.Status = KRStatus.Completed;
            }
            else if (keyResult.CurrentValue > 0)
            {
                keyResult.Status = KRStatus.InProgress;
            }

            await _keyResultRepository.UpdateKeyResultAsync(keyResult);
            var updated = await _progressUpdateRepository.UpdateProgressUpdateAsync(progressUpdate);
            await _notificationService.NotifyProgressUpdateApprovalAsync(progressUpdateId, progressUpdate.UpdatedById, true);

            return MapToProgressUpdateDTO(updated);
        }

        public async Task<ProgressUpdateDTO?> RejectProgressUpdateAsync(int progressUpdateId, int managerId, string? comments = null)
        {
            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null) return null;

            progressUpdate.Status = UpdateStatus.Rejected;
            progressUpdate.ApprovedById = managerId;
            progressUpdate.ApprovalDate = DateTime.UtcNow;
            if (!string.IsNullOrEmpty(comments))
            {
                progressUpdate.Comments = comments;
            }

            var updated = await _progressUpdateRepository.UpdateProgressUpdateAsync(progressUpdate);
            await _notificationService.NotifyProgressUpdateApprovalAsync(progressUpdateId, progressUpdate.UpdatedById, false);

            return MapToProgressUpdateDTO(updated);
        }

        public async Task<bool> AddCommentAsync(int keyResultId, int managerId, string commentText)
        {
            var comment = new Comment
            {
                KeyResultId = keyResultId,
                CommenterId = managerId,
                CommentText = commentText
            };

            return await Task.FromResult(true);
        }

        public async Task<IEnumerable<KeyResultDTO>> GetTeamKeyResultsAsync(int managerId)
        {
            var objectives = await _objectiveRepository.GetActiveObjectivesByAssigneeAsync(managerId);
            var keyResults = new List<KeyResult>();

            foreach (var objective in objectives)
            {
                var objectiveKeyResults = await _keyResultRepository.GetKeyResultsByObjectiveAsync(objective.ObjectiveId);
                keyResults.AddRange(objectiveKeyResults);
            }

            return keyResults.Select(MapToKeyResultDTO);
        }

        // UPDATED: Mapping method now includes new flags
        private static ObjectiveDTO MapToObjectiveDTO(Objective objective)
        {
            var completedCount = objective.KeyResults?.Count(kr => kr.Status == KRStatus.Completed) ?? 0;
            var inProgressCount = objective.KeyResults?.Count(kr => kr.Status == KRStatus.InProgress) ?? 0;
            var totalCount = objective.KeyResults?.Count() ?? 0;
            double overallProgress = totalCount > 0 ? (double)completedCount / totalCount * 100 : 0;

            return new ObjectiveDTO
            {
                ObjectiveId = objective.ObjectiveId,
                Title = objective.Title,
                Description = objective.Description,
                Priority = objective.Priority.ToString(),
                StartDate = objective.StartDate,
                EndDate = objective.EndDate,
                CreatedBy = objective.CreatedBy?.FullName ?? "Unknown",
                AssignedTo = objective.AssignedTo?.FullName ?? "Unassigned",
                Status = objective.Status.ToString(),
                IsManagerCompleted = objective.IsManagerCompleted,
                IsAdminApproved = objective.IsAdminApproved,
                CreatedAt = objective.CreatedAt,
                KeyResults = objective.KeyResults?.Select(MapToKeyResultDTO).ToList() ?? new(),
                CompletedKeyResults = completedCount,
                InProgressKeyResults = inProgressCount,
                TotalKeyResults = totalCount,
                OverallProgress = overallProgress
            };
        }


        private static KeyResultDTO MapToKeyResultDTO(KeyResult keyResult)
        {
            return new KeyResultDTO
            {
                KeyResultId = keyResult.KeyResultId,
                ObjectiveId = keyResult.ObjectiveId,
                Title = keyResult.Title ?? "Untitled",
                TargetType = keyResult.TargetType.ToString(),
                TargetValue = keyResult.TargetValue,
                CurrentValue = keyResult.CurrentValue,
                AssignedTo = keyResult.AssignedTo?.FullName ?? "Unassigned",
                Status = keyResult.Status.ToString(),
                CreatedAt = keyResult.CreatedAt
            };
        }

        private static ProgressUpdateDTO MapToProgressUpdateDTO(ProgressUpdate progressUpdate)
        {
            return new ProgressUpdateDTO
            {
                ProgressUpdateId = progressUpdate.ProgressUpdateId,
                KeyResultId = progressUpdate.KeyResultId,
                UpdatedBy = progressUpdate.UpdatedBy?.FullName ?? "Unknown User",
                UpdateDate = progressUpdate.UpdateDate,
                CurrentValue = progressUpdate.CurrentValue,
                Comments = progressUpdate.Comments ?? "",
                Status = progressUpdate.Status.ToString(),
                ApprovedBy = progressUpdate.ApprovedBy?.FullName,
                ApprovalDate = progressUpdate.ApprovalDate
            };
        }
    }
}
