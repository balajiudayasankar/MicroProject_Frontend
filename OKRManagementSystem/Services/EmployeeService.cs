using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Services
{
    public class EmployeeService : IEmployeeService
    {
        private readonly IKeyResultRepository _keyResultRepository;
        private readonly IProgressUpdateRepository _progressUpdateRepository;
        private readonly INotificationRepository _notificationRepository;
        private readonly INotificationService _notificationService;

        public EmployeeService(
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            INotificationRepository notificationRepository,
            INotificationService notificationService)
        {
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _notificationRepository = notificationRepository;
            _notificationService = notificationService;
        }

        public async Task<IEnumerable<KeyResultDTO>> GetAssignedKeyResultsAsync(int employeeId)
        {
            var keyResults = await _keyResultRepository.GetKeyResultsByAssigneeAsync(employeeId);
            return keyResults.Select(MapToKeyResultDTO);
        }

       public async Task<ProgressUpdateDTO> SubmitProgressUpdateAsync(CreateProgressUpdateDTO createProgressUpdateDto, int employeeId)
{
    try
    {
        var progressUpdate = new ProgressUpdate
        {
            KeyResultId = createProgressUpdateDto.KeyResultId,
            UpdatedById = employeeId,
            CurrentValue = createProgressUpdateDto.CurrentValue,
            Comments = createProgressUpdateDto.Comments ?? string.Empty,
            Status = UpdateStatus.Pending,
            UpdateDate = DateTime.UtcNow
        };

        var created = await _progressUpdateRepository.CreateProgressUpdateAsync(progressUpdate);
        
        // Get the key result with objective info for notification
        var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(createProgressUpdateDto.KeyResultId);
        if (keyResult?.Objective?.AssignedToId != null)
        {
            try 
            {
                await _notificationService.NotifyProgressUpdateSubmissionAsync(created.ProgressUpdateId, keyResult.Objective.AssignedToId);
            }
            catch (Exception ex)
            {
                // Log notification error but don't fail the progress update
                Console.WriteLine($"Failed to send notification: {ex.Message}");
            }
        }

        return MapToProgressUpdateDTO(created);
    }
    catch (Exception ex)
    {
        Console.WriteLine($"Error in SubmitProgressUpdateAsync: {ex.Message}");
        Console.WriteLine($"Stack trace: {ex.StackTrace}");
        throw;
    }
}


        public async Task<IEnumerable<ProgressUpdateDTO>> GetMyProgressUpdatesAsync(int employeeId)
        {
            var progressUpdates = await _progressUpdateRepository.GetProgressUpdatesByUserAsync(employeeId);
            return progressUpdates.Select(MapToProgressUpdateDTO);
        }

        public async Task<IEnumerable<NotificationDTO>> GetMyNotificationsAsync(int employeeId)
        {
            var notifications = await _notificationRepository.GetNotificationsByUserAsync(employeeId);
            return notifications.Select(n => new NotificationDTO
            {
                NotificationId = n.NotificationId,
                Message = n.Message,
                CreatedAt = n.CreatedAt,
                IsRead = n.IsRead,
                RelatedEntityId = n.RelatedEntityId
            });
        }

        public async Task<bool> MarkNotificationAsReadAsync(int notificationId, int employeeId)
        {
            var notifications = await _notificationRepository.GetNotificationsByUserAsync(employeeId);
            var notification = notifications.FirstOrDefault(n => n.NotificationId == notificationId);
            
            if (notification == null) return false;

            await _notificationRepository.MarkAsReadAsync(notificationId);
            return true;
        }

        private static KeyResultDTO MapToKeyResultDTO(KeyResult keyResult)
{
    return new KeyResultDTO
    {
        KeyResultId = keyResult.KeyResultId,
        ObjectiveId = keyResult.ObjectiveId,
        Title = keyResult.Title,
        TargetType = keyResult.TargetType.ToString(),
        TargetValue = keyResult.TargetValue,
        CurrentValue = keyResult.CurrentValue,
        AssignedTo = keyResult.AssignedTo?.FullName ?? "Unassigned", // Add null check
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
                UpdatedBy = progressUpdate.UpdatedBy.FullName,
                UpdateDate = progressUpdate.UpdateDate,
                CurrentValue = progressUpdate.CurrentValue,
                Comments = progressUpdate.Comments,
                Status = progressUpdate.Status.ToString(),
                ApprovedBy = progressUpdate.ApprovedBy?.FullName,
                ApprovalDate = progressUpdate.ApprovalDate
            };
        }
    }
}
