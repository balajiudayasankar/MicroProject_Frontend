using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IEmployeeService
    {
        Task<IEnumerable<KeyResultDTO>> GetAssignedKeyResultsAsync(int employeeId);
        Task<ProgressUpdateDTO> SubmitProgressUpdateAsync(CreateProgressUpdateDTO createProgressUpdateDto, int employeeId);
        Task<IEnumerable<ProgressUpdateDTO>> GetMyProgressUpdatesAsync(int employeeId);
        Task<IEnumerable<NotificationDTO>> GetMyNotificationsAsync(int employeeId);
        Task<bool> MarkNotificationAsReadAsync(int notificationId, int employeeId);
    }
}
