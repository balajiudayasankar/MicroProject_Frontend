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
        private readonly IUserRepository _userRepository; // Add this dependency

        public ManagerService(
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            INotificationService notificationService,
            IManagerTeamRepository managerTeamRepository,
            IUserRepository userRepository) // Add this parameter
        {
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _notificationService = notificationService;
            _managerTeamRepository = managerTeamRepository;
            _userRepository = userRepository; // Add this assignment
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetAssignedObjectivesAsync(int managerId)
        {
            var objectives = await _objectiveRepository.GetObjectivesByAssigneeAsync(managerId);
            return objectives.Select(MapToObjectiveDTO);
        }

        // Team Management Methods - IMPLEMENTED
        public async Task<IEnumerable<UserDTO>> GetMyTeamAsync(int managerId)
        {
            var teamMembers = await _managerTeamRepository.GetTeamMembersAsync(managerId);
            return teamMembers.Select(user => new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                CreatedAt = user.CreatedAt
            });
        }

        public async Task<IEnumerable<UserDTO>> GetAvailableEmployeesAsync()
        {
            var availableEmployees = await _managerTeamRepository.GetAvailableEmployeesAsync();
            return availableEmployees.Select(user => new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                CreatedAt = user.CreatedAt
            });
        }

        public async Task<bool> AddEmployeeToTeamAsync(int managerId, int employeeId)
        {
            // Use UserRepository instead of direct context access
            var employee = await _userRepository.GetUserByIdAsync(employeeId);
            if (employee == null || employee.Role != Role.Employee || !employee.IsActive)
            {
                throw new ArgumentException("Invalid employee");
            }

            var isAlreadyInTeam = await _managerTeamRepository.IsEmployeeInTeamAsync(managerId, employeeId);
            if (isAlreadyInTeam)
            {
                throw new ArgumentException("Employee is already in your team");
            }

            await _managerTeamRepository.AddEmployeeToTeamAsync(managerId, employeeId);
            return true;
        }

        public async Task<bool> RemoveEmployeeFromTeamAsync(int managerId, int employeeId)
        {
            return await _managerTeamRepository.RemoveEmployeeFromTeamAsync(managerId, employeeId);
        }

        // Existing Key Result Methods
        public async Task<IEnumerable<KeyResultDTO>> CreateKeyResultsAsync(int objectiveId, List<CreateKeyResultDTO> createKeyResultDtos)
        {
            var results = new List<KeyResultDTO>();

            foreach (var dto in createKeyResultDtos)
            {
                if (!Enum.TryParse<TargetType>(dto.TargetType, true, out var targetType))
                {
                    throw new ArgumentException($"Invalid target type: {dto.TargetType}");
                }

                var keyResult = new KeyResult
                {
                    ObjectiveId = objectiveId,
                    Title = dto.Title,
                    TargetType = targetType,
                    TargetValue = dto.TargetValue,
                    AssignedToId = dto.AssignedToId,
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

        // Progress Update Methods
        public async Task<IEnumerable<ProgressUpdateDTO>> GetPendingApprovalsAsync(int managerId)
        {
            var pendingUpdates = await _progressUpdateRepository.GetPendingApprovalsForManagerAsync(managerId);
            return pendingUpdates.Select(MapToProgressUpdateDTO);
        }

        public async Task<ProgressUpdateDTO?> ApproveProgressUpdateAsync(int progressUpdateId, int managerId, string? comments = null)
        {
            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null) return null;

            var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(progressUpdate.KeyResultId);
            if (keyResult == null) return null;

            // Calculate total approved progress for this key result
            var allUpdatesForKR = await _progressUpdateRepository.GetProgressUpdatesByKeyResultAsync(progressUpdate.KeyResultId);
            var approvedUpdates = allUpdatesForKR.Where(pu => pu.Status == UpdateStatus.Approved);
            var totalApprovedValue = approvedUpdates.Sum(pu => pu.CurrentValue);

            // Check if approving this update would exceed target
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

            // Update key result with the new cumulative value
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
            var objectives = await _objectiveRepository.GetObjectivesByAssigneeAsync(managerId);
            var keyResults = new List<KeyResult>();

            foreach (var objective in objectives)
            {
                var objectiveKeyResults = await _keyResultRepository.GetKeyResultsByObjectiveAsync(objective.ObjectiveId);
                keyResults.AddRange(objectiveKeyResults);
            }

            return keyResults.Select(MapToKeyResultDTO);
        }

        // Mapping Methods
        private static ObjectiveDTO MapToObjectiveDTO(Objective objective)
        {
            return new ObjectiveDTO
            {
                ObjectiveId = objective.ObjectiveId,
                Title = objective.Title,
                Description = objective.Description,
                StartDate = objective.StartDate,
                EndDate = objective.EndDate,
                CreatedBy = objective.CreatedBy?.FullName ?? "Unknown",
                AssignedTo = objective.AssignedTo?.FullName ?? "Unassigned",
                Status = objective.Status.ToString(),
                CreatedAt = objective.CreatedAt,
                KeyResults = objective.KeyResults?.Select(MapToKeyResultDTO).ToList() ?? new List<KeyResultDTO>()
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
