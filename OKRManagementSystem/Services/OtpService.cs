using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Services.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace OKRManagementSystem.Services
{
    public class OtpService : IOtpService
    {
        private readonly ApplicationDbContext _context;
        private readonly IEmailService _emailService;

        public OtpService(ApplicationDbContext context, IEmailService emailService)
        {
            _context = context;
            _emailService = emailService;
        }

        public async Task<string> GenerateOtpAsync(string email, OtpType type)
        {
            // Generate 6-digit OTP
            var random = new Random();
            var otpCode = random.Next(100000, 999999).ToString();

            // Invalidate existing OTPs
            var existingOtps = await _context.OtpVerifications
                .Where(o => o.Email == email && o.Type == type && !o.IsUsed)
                .ToListAsync();

            foreach (var otp in existingOtps)
            {
                otp.IsUsed = true;
            }

            // Create new OTP
            var otpVerification = new OtpVerification
            {
                Email = email,
                OtpCode = otpCode,
                Type = type,
                ExpiresAt = DateTime.UtcNow.AddMinutes(15) // 15 minutes expiry
            };

            _context.OtpVerifications.Add(otpVerification);
            await _context.SaveChangesAsync();

            // Send email
            await SendOtpEmail(email, otpCode, type);

            return otpCode;
        }

        public async Task<bool> VerifyOtpAsync(string email, string otpCode, OtpType type)
        {
            var otp = await _context.OtpVerifications
                .FirstOrDefaultAsync(o => o.Email == email && o.OtpCode == otpCode && 
                                         o.Type == type && !o.IsUsed && o.ExpiresAt > DateTime.UtcNow);

            return otp != null;
        }

        public async Task<bool> ResetPasswordWithOtpAsync(string email, string otpCode, string newPassword)
        {
            var otp = await _context.OtpVerifications
                .FirstOrDefaultAsync(o => o.Email == email && o.OtpCode == otpCode && 
                                         o.Type == OtpType.PasswordReset && !o.IsUsed && o.ExpiresAt > DateTime.UtcNow);

            if (otp == null) return false;

            var user = await _context.Users.FirstOrDefaultAsync(u => u.Email == email);
            if (user == null) return false;

            // Update password
            user.PasswordHash = BCrypt.Net.BCrypt.HashPassword(newPassword);
            user.IsTemporaryPassword = false;
            user.UpdatedAt = DateTime.UtcNow;

            // Mark OTP as used
            otp.IsUsed = true;

            await _context.SaveChangesAsync();
            return true;
        }

        private async Task SendOtpEmail(string email, string otpCode, OtpType type)
        {
            var subject = type == OtpType.PasswordReset ? "Password Reset OTP" : "Email Verification OTP";
            var body = $@"
                <html>
                <body>
                    <h2>{subject}</h2>
                    <p>Your OTP code is:</p>
                    <div style='background-color: #f5f5f5; padding: 20px; margin: 15px 0; text-align: center; border: 2px solid #007bff; border-radius: 8px;'>
                        <h1 style='color: #007bff; font-family: monospace; letter-spacing: 5px;'>{otpCode}</h1>
                    </div>
                    <p>This OTP is valid for 15 minutes.</p>
                    <p>Best regards,<br/>OKR Management Team</p>
                </body>
                </html>";

            await _emailService.SendEmailAsync(email, subject, body);
        }
    }
}