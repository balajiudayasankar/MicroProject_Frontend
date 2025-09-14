using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IAuthService
    {
        Task<LoginResponseDTO?> LoginAsync(LoginDTO loginDto);
        Task<UserDTO?> RegisterAsync(CreateUserDTO createUserDto);
        Task<string> GenerateJwtTokenAsync(UserDTO user);
        Task<bool> ValidateTokenAsync(string token);
    }
}
