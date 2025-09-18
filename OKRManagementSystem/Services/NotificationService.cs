using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;
using OKRManagementSystem.Utils;

namespace OKRManagementSystem.Services
{
    public class NotificationService : INotificationService
    {
        private readonly ApplicationDbContext _context;
        private readonly INotificationRepository _notificationRepository;
        private readonly IUserRepository _userRepository;
        private readonly IObjectiveRepository _objectiveRepository;
        private readonly IKeyResultRepository _keyResultRepository;
        private readonly IProgressUpdateRepository _progressUpdateRepository;
        private readonly IConfiguration _configuration;
        private readonly IEmailService _emailService;
        public NotificationService(
            INotificationRepository notificationRepository,
            IUserRepository userRepository,
            IEmailService emailService,
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            IConfiguration configuration, ApplicationDbContext context)
        {
            _notificationRepository = notificationRepository;
            _userRepository = userRepository;
            _emailService = emailService;
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _configuration = configuration;
            _context = context;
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
            // Send in-app notification
            var notification = new Notification
            {
                RecipientId = employeeId,
                Message = "You have been assigned a new key result.",
                RelatedEntityId = keyResultId
            };
            await _notificationRepository.CreateNotificationAsync(notification);

            // Send email notification
            var employee = await _userRepository.GetUserByIdAsync(employeeId);
            if (employee != null)
            {
                // You'll need to get key result and objective details here
                await _emailService.SendKeyResultAssignmentEmailAsync(
                    employee.Email,
                    employee.FullName,
                    "New Key Result", // Get actual title from database
                    "Related Objective" // Get actual objective title
                );
            }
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
            var message = isApproved ? "Your progress update has been approved." : "Your progress update needs revision.";

            // Send in-app notification
            var notification = new Notification
            {
                RecipientId = employeeId,
                Message = message,
                RelatedEntityId = progressUpdateId
            };
            await _notificationRepository.CreateNotificationAsync(notification);

            // Send email notification
            var employee = await _userRepository.GetUserByIdAsync(employeeId);
            if (employee != null)
            {
                await _emailService.SendProgressApprovalEmailAsync(
                    employee.Email,
                    employee.FullName,
                    "Key Result", // Get actual key result title
                    isApproved
                );
            }
        }
        public async Task NotifyObjectiveCompletionSubmittedAsync(int objectiveId, int managerId)
{
    try
    {
        var objective = await _context.Objectives
            .Include(o => o.AssignedTo)
            .FirstOrDefaultAsync(o => o.ObjectiveId == objectiveId);

        if (objective?.AssignedTo == null) return;

        // Get all admin users to notify them
        var adminUsers = await _context.Users
            .Where(u => u.Role == Role.Admin && u.IsActive)
            .ToListAsync();

        foreach (var admin in adminUsers)
        {
            var notification = new Notification
            {
                RecipientId = admin.UserId,
                Message = $"Manager {objective.AssignedTo.FullName} has submitted objective '{objective.Title}' for completion approval.",
                RelatedEntityId = objectiveId,
                CreatedAt = DateTime.UtcNow,
                IsRead = false
            };

            _context.Notifications.Add(notification);
        }

        await _context.SaveChangesAsync();
    }
    catch (Exception ex)
    {
        Console.WriteLine($"Error sending objective completion notification: {ex.Message}");
    }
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
