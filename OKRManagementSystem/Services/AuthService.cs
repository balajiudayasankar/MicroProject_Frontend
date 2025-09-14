using BCrypt.Net;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;
using OKRManagementSystem.Utils;
using System.Security.Claims;

namespace OKRManagementSystem.Services
{
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;
        private readonly IConfiguration _configuration;

        public AuthService(IUserRepository userRepository, IConfiguration configuration)
        {
            _userRepository = userRepository;
            _configuration = configuration;
        }

        public async Task<LoginResponseDTO?> LoginAsync(LoginDTO loginDto)
        {
            var user = await _userRepository.GetUserByEmailAsync(loginDto.Email);
            if (user == null || !BCrypt.Net.BCrypt.Verify(loginDto.Password, user.PasswordHash))
            {
                return null;
            }

            var userDto = new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                CreatedAt = user.CreatedAt
            };

            var token = await GenerateJwtTokenAsync(userDto);
            return new LoginResponseDTO
            {
                Token = token,
                User = userDto
            };
        }

        public async Task<UserDTO?> RegisterAsync(CreateUserDTO createUserDto)
        {
            var existingUser = await _userRepository.GetUserByEmailAsync(createUserDto.Email);
            if (existingUser != null)
            {
                return null;
            }

            var hashedPassword = BCrypt.Net.BCrypt.HashPassword(createUserDto.Password);

            if (!Enum.TryParse<Role>(createUserDto.Role, out var role))
            {
                throw new ArgumentException("Invalid role specified");
            }

            var user = new User
            {
                FullName = createUserDto.FullName,
                Email = createUserDto.Email.ToLower(), // Lowercase the email
                PasswordHash = hashedPassword,
                Role = role,
                IsActive = true
            };

            var createdUser = await _userRepository.CreateUserAsync(user);

            return new UserDTO
            {
                UserId = createdUser.UserId,
                FullName = createdUser.FullName,
                Email = createdUser.Email,
                Role = createdUser.Role.ToString(),
                IsActive = createdUser.IsActive,
                CreatedAt = createdUser.CreatedAt
            };
        }

        public async Task<string> GenerateJwtTokenAsync(UserDTO user)
        {
            // Ensure the correct, case-sensitive role is passed to claims
            return await Task.FromResult(JwtHelper.GenerateToken(user, _configuration));
        }

        public async Task<bool> ValidateTokenAsync(string token)
        {
            var principal = JwtHelper.ValidateToken(token, _configuration);
            return await Task.FromResult(principal != null);
        }
    }
}
