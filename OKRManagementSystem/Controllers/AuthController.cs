using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;
        private readonly IOtpService _otpService;
        private readonly ApplicationDbContext _context;

        public AuthController(
            IAuthService authService,
            IOtpService otpService,
            ApplicationDbContext context)
        {
            _authService = authService;
            _otpService = otpService;
            _context = context;
        }

        [HttpPost("login")]
        public async Task<ActionResult<LoginResponseDTO>> Login([FromBody] LoginDTO loginDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var result = await _authService.LoginAsync(loginDto);
            if (result == null)
            {
                return Unauthorized(new { message = "Invalid email or password" });
            }

            return Ok(result);
        }

        [HttpPost("register")]
        public async Task<ActionResult<UserDTO>> Register([FromBody] CreateUserDTO createUserDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var result = await _authService.RegisterAsync(createUserDto);
                if (result == null)
                {
                    return BadRequest(new { message = "User with this email already exists" });
                }

                return CreatedAtAction(nameof(Register), new { id = result.UserId }, result);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("validate-token")]
        public async Task<ActionResult<bool>> ValidateToken([FromBody] string token)
        {
            var isValid = await _authService.ValidateTokenAsync(token);
            return Ok(new { isValid });
        }

        [HttpPost("forgot-password")]
        public async Task<ActionResult> ForgotPassword([FromBody] ForgotPasswordDTO forgotPasswordDto)
        {
            try
            {
                var user = await _context.Users.FirstOrDefaultAsync(u => u.Email == forgotPasswordDto.Email);
                if (user == null)
                {
                    return Ok(new { message = "If the email exists, an OTP has been sent." });
                }

                await _otpService.GenerateOtpAsync(forgotPasswordDto.Email, OtpType.PasswordReset);
                return Ok(new { message = "OTP sent to your email address." });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to send OTP" });
            }
        }

        [HttpPost("verify-otp")]
        public async Task<ActionResult> VerifyOtp([FromBody] VerifyOtpDTO verifyOtpDto)
        {
            var isValid = await _otpService.VerifyOtpAsync(verifyOtpDto.Email, verifyOtpDto.OtpCode, OtpType.PasswordReset);
            return Ok(new { isValid });
        }

        [HttpPost("reset-password")]
        public async Task<ActionResult> ResetPassword([FromBody] ResetPasswordDTO resetPasswordDto)
        {
            try
            {
                var success = await _otpService.ResetPasswordWithOtpAsync(
                    resetPasswordDto.Email,
                    resetPasswordDto.OtpCode,
                    resetPasswordDto.NewPassword
                );

                if (!success)
                {
                    return BadRequest(new { message = "Invalid OTP or expired" });
                }

                return Ok(new { message = "Password reset successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to reset password" });
            }
        }

    }
}
