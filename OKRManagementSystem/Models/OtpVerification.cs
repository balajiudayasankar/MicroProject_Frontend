// Models/OtpVerification.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Models
{
    public class OtpVerification
    {
        [Key]
        public int OtpId { get; set; }
        
        [Required, EmailAddress]
        public string Email { get; set; } = string.Empty;
        
        [Required, MaxLength(6)]
        public string OtpCode { get; set; } = string.Empty;
        
        public OtpType Type { get; set; }
        public DateTime ExpiresAt { get; set; }
        public bool IsUsed { get; set; } = false;
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    }

    public enum OtpType
    {
        PasswordReset,
        EmailVerification
    }
}
