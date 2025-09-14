namespace OKRManagementSystem.DTOs
{
    public class NotificationDTO
    {
        public int NotificationId { get; set; }
        public string Message { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
        public bool IsRead { get; set; }
        public int? RelatedEntityId { get; set; }
    }

    public class CreateNotificationDTO
    {
        public int RecipientId { get; set; }
        public string Message { get; set; } = string.Empty;
        public int? RelatedEntityId { get; set; }
    }
}
