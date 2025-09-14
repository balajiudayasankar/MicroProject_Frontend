using OKRManagementSystem.Models;

namespace OKRManagementSystem.Repositories.Interfaces
{
    public interface INotificationRepository
    {
        Task<IEnumerable<Notification>> GetNotificationsByUserAsync(int userId);
        Task<IEnumerable<Notification>> GetUnreadNotificationsByUserAsync(int userId);
        Task<Notification> CreateNotificationAsync(Notification notification);
        Task<Notification> MarkAsReadAsync(int notificationId);
        Task<bool> DeleteNotificationAsync(int id);
    }
}
