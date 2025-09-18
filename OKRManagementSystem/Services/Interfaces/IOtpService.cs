using OKRManagementSystem.Models;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IOtpService
    {
        Task<string> GenerateOtpAsync(string email, OtpType type);
        Task<bool> VerifyOtpAsync(string email, string otpCode, OtpType type);
        Task<bool> ResetPasswordWithOtpAsync(string email, string otpCode, string newPassword);
    }
}
