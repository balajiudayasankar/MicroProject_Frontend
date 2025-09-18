using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface INotificationService
    {
        Task SendNotificationAsync(CreateNotificationDTO createNotificationDto);
        Task SendEmailNotificationAsync(int userId, string subject, string message);
        Task NotifyObjectiveAssignmentAsync(int objectiveId, int managerId);
        Task NotifyKeyResultAssignmentAsync(int keyResultId, int employeeId);
        Task NotifyProgressUpdateSubmissionAsync(int progressUpdateId, int managerId);
        Task NotifyProgressUpdateApprovalAsync(int progressUpdateId, int employeeId, bool isApproved);
        Task NotifyOverdueTasksAsync();
        Task NotifyObjectiveCompletionSubmittedAsync(int objectiveId, int managerId);

    }
}
