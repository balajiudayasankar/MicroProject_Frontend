using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;
using OKRManagementSystem.Utils;

namespace OKRManagementSystem.Services
{
    public class NotificationService : INotificationService
    {
        private readonly INotificationRepository _notificationRepository;
        private readonly IUserRepository _userRepository;
        private readonly IObjectiveRepository _objectiveRepository;
        private readonly IKeyResultRepository _keyResultRepository;
        private readonly IProgressUpdateRepository _progressUpdateRepository;
        private readonly IConfiguration _configuration;

        public NotificationService(
            INotificationRepository notificationRepository,
            IUserRepository userRepository,
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            IConfiguration configuration)
        {
            _notificationRepository = notificationRepository;
            _userRepository = userRepository;
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _configuration = configuration;
        }

        public async Task SendNotificationAsync(CreateNotificationDTO createNotificationDto)
        {
            var notification = new Notification
            {
                RecipientId = createNotificationDto.RecipientId,
                Message = createNotificationDto.Message,
                RelatedEntityId = createNotificationDto.RelatedEntityId
            };

            await _notificationRepository.CreateNotificationAsync(notification);
        }

        public async Task SendEmailNotificationAsync(int userId, string subject, string message)
        {
            var user = await _userRepository.GetUserByIdAsync(userId);
            if (user != null)
            {
                await EmailHelper.SendEmailAsync(user.Email, subject, message, _configuration);
            }
        }

        public async Task NotifyObjectiveAssignmentAsync(int objectiveId, int managerId)
        {
            var objective = await _objectiveRepository.GetObjectiveByIdAsync(objectiveId);
            if (objective == null) return;

            var message = $"You have been assigned a new objective: {objective.Title}";
            
            await SendNotificationAsync(new CreateNotificationDTO
            {
                RecipientId = managerId,
                Message = message,
                RelatedEntityId = objectiveId
            });

            var emailMessage = EmailHelper.GenerateObjectiveAssignmentEmail(objective.AssignedTo.FullName, objective.Title);
            await SendEmailNotificationAsync(managerId, "New Objective Assigned", emailMessage);
        }

        public async Task NotifyKeyResultAssignmentAsync(int keyResultId, int employeeId)
        {
            var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(keyResultId);
            if (keyResult == null) return;

            var message = $"You have been assigned a new key result: {keyResult.Title}";
            
            await SendNotificationAsync(new CreateNotificationDTO
            {
                RecipientId = employeeId,
                Message = message,
                RelatedEntityId = keyResultId
            });

            var emailMessage = EmailHelper.GenerateKeyResultAssignmentEmail(
                keyResult.AssignedTo.FullName, 
                keyResult.Title, 
                keyResult.Objective.Title);
            await SendEmailNotificationAsync(employeeId, "New Key Result Assigned", emailMessage);
        }

        public async Task NotifyProgressUpdateSubmissionAsync(int progressUpdateId, int managerId)
        {
            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null) return;

            var message = $"{progressUpdate.UpdatedBy.FullName} submitted a progress update for: {progressUpdate.KeyResult.Title}";
            
            await SendNotificationAsync(new CreateNotificationDTO
            {
                RecipientId = managerId,
                Message = message,
                RelatedEntityId = progressUpdateId
            });

            var emailMessage = EmailHelper.GenerateProgressUpdateNotificationEmail(
                progressUpdate.KeyResult.Objective.AssignedTo.FullName,
                progressUpdate.UpdatedBy.FullName,
                progressUpdate.KeyResult.Title);
            await SendEmailNotificationAsync(managerId, "Progress Update Submitted", emailMessage);
        }

        public async Task NotifyProgressUpdateApprovalAsync(int progressUpdateId, int employeeId, bool isApproved)
        {
            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null) return;

            var status = isApproved ? "approved" : "rejected";
            var message = $"Your progress update for '{progressUpdate.KeyResult.Title}' has been {status}";
            
            await SendNotificationAsync(new CreateNotificationDTO
            {
                RecipientId = employeeId,
                Message = message,
                RelatedEntityId = progressUpdateId
            });

            var emailMessage = EmailHelper.GenerateApprovalNotificationEmail(
                progressUpdate.UpdatedBy.FullName,
                progressUpdate.KeyResult.Title,
                isApproved,
                progressUpdate.Comments);
            await SendEmailNotificationAsync(employeeId, $"Progress Update {char.ToUpper(status[0])}{status.Substring(1)}", emailMessage);
        }

        public async Task NotifyOverdueTasksAsync()
        {
            var objectives = await _objectiveRepository.GetAllObjectivesAsync();
            var overdueObjectives = objectives.Where(o => 
                o.Status == ObjectiveStatus.Active && 
                o.EndDate < DateTime.UtcNow).ToList();

            foreach (var objective in overdueObjectives)
            {
                var message = $"Objective '{objective.Title}' is overdue (due: {objective.EndDate:yyyy-MM-dd})";
                
                await SendNotificationAsync(new CreateNotificationDTO
                {
                    RecipientId = objective.AssignedToId,
                    Message = message,
                    RelatedEntityId = objective.ObjectiveId
                });

                await SendNotificationAsync(new CreateNotificationDTO
                {
                    RecipientId = objective.CreatedById,
                    Message = message,
                    RelatedEntityId = objective.ObjectiveId
                });
            }

            var keyResults = await _keyResultRepository.GetAllKeyResultsAsync();
            var overdueKeyResults = keyResults.Where(kr => 
                kr.Status == KRStatus.InProgress && 
                kr.Objective.EndDate < DateTime.UtcNow).ToList();

            foreach (var keyResult in overdueKeyResults)
            {
                var message = $"Key Result '{keyResult.Title}' is overdue (due: {keyResult.Objective.EndDate:yyyy-MM-dd})";
                
                await SendNotificationAsync(new CreateNotificationDTO
                {
                    RecipientId = keyResult.AssignedToId,
                    Message = message,
                    RelatedEntityId = keyResult.KeyResultId
                });
            }
        }
    }
}
