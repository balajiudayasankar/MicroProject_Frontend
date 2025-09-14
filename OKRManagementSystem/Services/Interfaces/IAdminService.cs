using OKRManagementSystem.DTOs;

namespace OKRManagementSystem.Services.Interfaces
{
    public interface IAdminService
    {
        Task<IEnumerable<UserDTO>> GetAllUsersAsync();
        Task<UserDTO?> GetUserByIdAsync(int id);
        Task<UserDTO> CreateUserAsync(CreateUserDTO createUserDto);
        Task<UserDTO?> UpdateUserAsync(int id, UpdateUserDTO updateUserDto);
        Task<bool> DeleteUserAsync(int id);
        Task<IEnumerable<ObjectiveDTO>> GetAllObjectivesAsync();
        Task<ObjectiveDTO> CreateObjectiveAsync(CreateObjectiveDTO createObjectiveDto, int adminId);
        Task<ObjectiveDTO?> UpdateObjectiveAsync(int id, UpdateObjectiveDTO updateObjectiveDto);
        Task<bool> DeleteObjectiveAsync(int id);
        Task<byte[]> GenerateReportAsync();
    }
}
