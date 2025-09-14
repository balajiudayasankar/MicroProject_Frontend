using System.Text;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Services
{
    public class AdminService : IAdminService
    {
        private readonly IUserRepository _userRepository;
        private readonly IObjectiveRepository _objectiveRepository;
        private readonly IKeyResultRepository _keyResultRepository;
        private readonly INotificationService _notificationService;

        public AdminService(
            IUserRepository userRepository,
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            INotificationService notificationService)
        {
            _userRepository = userRepository;
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _notificationService = notificationService;
        }

        public async Task<IEnumerable<UserDTO>> GetAllUsersAsync()
        {
            var users = await _userRepository.GetAllUsersAsync();
            return users.Select(u => new UserDTO
            {
                UserId = u.UserId,
                FullName = u.FullName,
                Email = u.Email,
                Role = u.Role.ToString(),
                IsActive = u.IsActive,
                CreatedAt = u.CreatedAt
            });
        }

        public async Task<UserDTO?> GetUserByIdAsync(int id)
        {
            var user = await _userRepository.GetUserByIdAsync(id);
            if (user == null) return null;

            return new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                CreatedAt = user.CreatedAt
            };
        }

        public async Task<UserDTO> CreateUserAsync(CreateUserDTO createUserDto)
        {
            var existingUser = await _userRepository.GetUserByEmailAsync(createUserDto.Email);
            if (existingUser != null)
            {
                throw new ArgumentException("User with this email already exists");
            }

            var hashedPassword = BCrypt.Net.BCrypt.HashPassword(createUserDto.Password);

            if (!Enum.TryParse<Role>(createUserDto.Role, true, out var role))
            {
                throw new ArgumentException("Invalid role specified");
            }

            var user = new User
            {
                FullName = createUserDto.FullName,
                Email = createUserDto.Email.ToLower(),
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

        public async Task<UserDTO?> UpdateUserAsync(int id, UpdateUserDTO updateUserDto)
        {
            var user = await _userRepository.GetUserByIdAsync(id);
            if (user == null) return null;

            if (!Enum.TryParse<Role>(updateUserDto.Role, true, out var role))
            {
                throw new ArgumentException("Invalid role specified");
            }

            user.FullName = updateUserDto.FullName;
            user.Email = updateUserDto.Email.ToLower();
            user.Role = role;
            user.IsActive = updateUserDto.IsActive;

            var updatedUser = await _userRepository.UpdateUserAsync(user);

            return new UserDTO
            {
                UserId = updatedUser.UserId,
                FullName = updatedUser.FullName,
                Email = updatedUser.Email,
                Role = updatedUser.Role.ToString(),
                IsActive = updatedUser.IsActive,
                CreatedAt = updatedUser.CreatedAt
            };
        }

        public async Task<bool> DeleteUserAsync(int id)
        {
            return await _userRepository.DeleteUserAsync(id);
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetAllObjectivesAsync()
        {
            var objectives = await _objectiveRepository.GetAllObjectivesAsync();
            return objectives.Select(MapToObjectiveDTO);
        }

        public async Task<ObjectiveDTO> CreateObjectiveAsync(CreateObjectiveDTO createObjectiveDto, int adminId)
        {
            var objective = new Objective
            {
                Title = createObjectiveDto.Title,
                Description = createObjectiveDto.Description,
                StartDate = createObjectiveDto.StartDate,
                EndDate = createObjectiveDto.EndDate,
                CreatedById = adminId,
                AssignedToId = createObjectiveDto.AssignedToId,
                Status = ObjectiveStatus.Planned
            };

            var createdObjective = await _objectiveRepository.CreateObjectiveAsync(objective);
            
            await _notificationService.NotifyObjectiveAssignmentAsync(createdObjective.ObjectiveId, createdObjective.AssignedToId);

            return MapToObjectiveDTO(createdObjective);
        }

        public async Task<ObjectiveDTO?> UpdateObjectiveAsync(int id, UpdateObjectiveDTO updateObjectiveDto)
        {
            var objective = await _objectiveRepository.GetObjectiveByIdAsync(id);
            if (objective == null) return null;

            if (!Enum.TryParse<ObjectiveStatus>(updateObjectiveDto.Status, true, out var status))
            {
                throw new ArgumentException("Invalid status specified");
            }

            objective.Title = updateObjectiveDto.Title;
            objective.Description = updateObjectiveDto.Description;
            objective.StartDate = updateObjectiveDto.StartDate;
            objective.EndDate = updateObjectiveDto.EndDate;
            objective.Status = status;

            var updatedObjective = await _objectiveRepository.UpdateObjectiveAsync(objective);
            return MapToObjectiveDTO(updatedObjective);
        }

        public async Task<bool> DeleteObjectiveAsync(int id)
        {
            return await _objectiveRepository.DeleteObjectiveAsync(id);
        }

        public async Task<byte[]> GenerateReportAsync()
        {
            var objectives = await _objectiveRepository.GetAllObjectivesAsync();
            
            var report = new StringBuilder();
            report.AppendLine("OKR Management System Report");
            report.AppendLine($"Generated on: {DateTime.UtcNow:yyyy-MM-dd HH:mm:ss} UTC");
            report.AppendLine("".PadRight(50, '='));
            report.AppendLine();

            foreach (var objective in objectives)
            {
                report.AppendLine($"Objective: {objective.Title}");
                report.AppendLine($"Status: {objective.Status}");
                report.AppendLine($"Assigned To: {objective.AssignedTo.FullName}");
                report.AppendLine($"Start Date: {objective.StartDate:yyyy-MM-dd}");
                report.AppendLine($"End Date: {objective.EndDate:yyyy-MM-dd}");
                
                if (objective.KeyResults.Any())
                {
                    report.AppendLine("Key Results:");
                    foreach (var kr in objective.KeyResults)
                    {
                        var progress = kr.TargetValue > 0 ? (kr.CurrentValue / kr.TargetValue) * 100 : 0;
                        report.AppendLine($"  - {kr.Title}: {progress:F1}% ({kr.CurrentValue}/{kr.TargetValue})");
                    }
                }
                
                report.AppendLine();
                report.AppendLine("".PadRight(30, '-'));
                report.AppendLine();
            }

            return Encoding.UTF8.GetBytes(report.ToString());
        }

        private static ObjectiveDTO MapToObjectiveDTO(Objective objective)
        {
            return new ObjectiveDTO
            {
                ObjectiveId = objective.ObjectiveId,
                Title = objective.Title,
                Description = objective.Description,
                StartDate = objective.StartDate,
                EndDate = objective.EndDate,
                CreatedBy = objective.CreatedBy.FullName,
                AssignedTo = objective.AssignedTo.FullName,
                Status = objective.Status.ToString(),
                CreatedAt = objective.CreatedAt,
                KeyResults = objective.KeyResults.Select(kr => new KeyResultDTO
                {
                    KeyResultId = kr.KeyResultId,
                    ObjectiveId = kr.ObjectiveId,
                    Title = kr.Title,
                    TargetType = kr.TargetType.ToString(),
                    TargetValue = kr.TargetValue,
                    CurrentValue = kr.CurrentValue,
                    AssignedTo = kr.AssignedTo.FullName,
                    Status = kr.Status.ToString(),
                    CreatedAt = kr.CreatedAt
                }).ToList()
            };
        }
    }
}
