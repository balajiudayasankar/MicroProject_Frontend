// Services/TeamManagementService.cs
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Services
{
    public class TeamManagementService : ITeamManagementService
    {
        private readonly IUserRepository _userRepository;
        private readonly IManagerTeamRepository _managerTeamRepository;
        private readonly IEmailService _emailService;

        public TeamManagementService(
            IUserRepository userRepository,
            IManagerTeamRepository managerTeamRepository,
            IEmailService emailService)
        {
            _userRepository = userRepository;
            _managerTeamRepository = managerTeamRepository;
            _emailService = emailService;
        }

        public async Task<UserDTO> PromoteEmployeeToManagerAsync(int employeeId, int adminId, string? notes)
        {
            // Validation
            if (employeeId <= 0)
                throw new ArgumentException("Valid employee ID is required.");

            if (adminId <= 0)
                throw new ArgumentException("Valid admin ID is required.");

            var employee = await _userRepository.GetUserByIdAsync(employeeId);
            if (employee == null)
                throw new ArgumentException("Employee not found.");

            if (employee.Role != Role.Employee)
                throw new ArgumentException("User must be an Employee to be promoted to Manager.");

            if (!employee.IsActive)
                throw new ArgumentException("Cannot promote inactive employee.");

            // Promote to Manager
            employee.Role = Role.Manager;
            employee.UpdatedAt = DateTime.UtcNow;

            var updatedUser = await _userRepository.UpdateUserAsync(employee);

            // Send promotion email
            try
            {
                await _emailService.SendPromotionEmailAsync(
                    updatedUser.Email,
                    updatedUser.FullName,
                    "Manager"
                );
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send promotion email: {ex.Message}");
            }

            return MapToUserDTO(updatedUser);
        }

        public async Task<UserDTO> DemoteManagerToEmployeeAsync(int managerId, int adminId, string? reason)
        {
            // Validation
            if (managerId <= 0)
                throw new ArgumentException("Valid manager ID is required.");

            var manager = await _userRepository.GetUserByIdAsync(managerId);
            if (manager == null)
                throw new ArgumentException("Manager not found.");

            if (manager.Role != Role.Manager)
                throw new ArgumentException("User must be a Manager to be demoted.");

            // Check if manager has active team assignments
            var activeAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(managerId);
            if (activeAssignments.Any())
            {
                throw new ArgumentException($"Cannot demote manager who has {activeAssignments.Count()} active team member(s). Please reassign employees first.");
            }

            // Demote to Employee
            manager.Role = Role.Employee;
            manager.UpdatedAt = DateTime.UtcNow;

            var updatedUser = await _userRepository.UpdateUserAsync(manager);

            // Send demotion email
            try
            {
                await _emailService.SendRoleChangeEmailAsync(
                    updatedUser.Email,
                    updatedUser.FullName,
                    "Employee",
                    reason
                );
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send demotion email: {ex.Message}");
            }

            return MapToUserDTO(updatedUser);
        }

        public async Task<IEnumerable<ManagerTeamDTO>> AssignEmployeesToManagerAsync(AssignEmployeeToManagerDTO dto, int adminId)
        {
            // Validation
            if (dto.ManagerId <= 0)
                throw new ArgumentException("Valid manager ID is required.");

            if (!dto.EmployeeIds.Any())
                throw new ArgumentException("At least one employee must be selected.");

            if (adminId <= 0)
                throw new ArgumentException("Valid admin ID is required.");

            var manager = await _userRepository.GetUserByIdAsync(dto.ManagerId);
            if (manager == null || manager.Role != Role.Manager || !manager.IsActive)
                throw new ArgumentException("Invalid manager specified.");

            var assignments = new List<ManagerTeamDTO>();

            foreach (var employeeId in dto.EmployeeIds.Distinct())
            {
                // Check if employee exists and is active
                var employee = await _userRepository.GetUserByIdAsync(employeeId);
                if (employee == null || employee.Role != Role.Employee || !employee.IsActive)
                {
                    throw new ArgumentException($"Employee with ID {employeeId} is invalid or inactive.");
                }

                // Check if already assigned to this manager
                var existingAssignment = await _managerTeamRepository.IsEmployeeAssignedToManagerAsync(dto.ManagerId, employeeId);
                if (existingAssignment)
                {
                    throw new ArgumentException($"Employee {employee.FullName} is already assigned to this manager.");
                }

                // Create assignment
                var managerTeam = new ManagerTeam
                {
                    ManagerId = dto.ManagerId,
                    EmployeeId = employeeId,
                    AssignedByAdminId = adminId,
                    Notes = dto.Notes
                };

                var created = await _managerTeamRepository.CreateTeamAssignmentAsync(managerTeam);
                assignments.Add(MapToManagerTeamDTO(created));

                // Send assignment email to employee
                try
                {
                    await _emailService.SendTeamAssignmentEmailAsync(
                        employee.Email,
                        employee.FullName,
                        manager.FullName
                    );
                }
                catch (Exception ex)
                {
                    Console.WriteLine($"Failed to send assignment email: {ex.Message}");
                }
            }

            return assignments;
        }

        public async Task<bool> UnassignEmployeeFromManagerAsync(int managerTeamId, string? reason)
        {
            if (managerTeamId <= 0)
                throw new ArgumentException("Valid manager team ID is required.");

            var assignment = await _managerTeamRepository.GetManagerTeamByIdAsync(managerTeamId);
            if (assignment == null)
                throw new ArgumentException("Team assignment not found.");

            if (!assignment.IsActive)
                throw new ArgumentException("Team assignment is already inactive.");

            var result = await _managerTeamRepository.DeactivateTeamAssignmentAsync(managerTeamId, reason);

            if (result)
            {
                // Send unassignment email
                try
                {
                    await _emailService.SendTeamUnassignmentEmailAsync(
                        assignment.Employee.Email,
                        assignment.Employee.FullName,
                        assignment.Manager.FullName,
                        reason
                    );
                }
                catch (Exception ex)
                {
                    Console.WriteLine($"Failed to send unassignment email: {ex.Message}");
                }
            }

            return result;
        }

        public async Task<TeamOverviewDTO> GetTeamOverviewAsync()
        {
            var managersWithTeams = await GetAllManagersWithTeamsAsync();
            var unassignedEmployees = await GetUnassignedEmployeesAsync();

            return new TeamOverviewDTO
            {
                TotalManagers = managersWithTeams.Count(),
                TotalEmployees = managersWithTeams.Sum(m => m.TotalEmployees) + unassignedEmployees.Count(),
                UnassignedEmployees = unassignedEmployees.Count(),
                Managers = managersWithTeams.ToList(),
                UnassignedEmployeesList = unassignedEmployees.ToList()
            };
        }

        public async Task<ManagerWithTeamDTO?> GetManagerWithTeamAsync(int managerId)
        {
            if (managerId <= 0) return null;

            var manager = await _userRepository.GetUserByIdAsync(managerId);
            if (manager == null || manager.Role != Role.Manager) return null;

            var teamAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(managerId);
            var teamMembers = teamAssignments.Select(ta => new EmployeeBasicDTO
            {
                UserId = ta.Employee.UserId,
                FullName = ta.Employee.FullName,
                Email = ta.Employee.Email,
                DepartmentName = ta.Employee.Department?.Name,
                DesignationTitle = ta.Employee.Designation?.Title,
                AssignedDate = ta.AssignedDate,
                ManagerNames = new List<string> { manager.FullName }
            }).ToList();

            return new ManagerWithTeamDTO
            {
                UserId = manager.UserId,
                FullName = manager.FullName,
                Email = manager.Email,
                DepartmentName = manager.Department?.Name,
                DesignationTitle = manager.Designation?.Title,
                TotalEmployees = teamMembers.Count,
                TeamMembers = teamMembers,
                PromotedToManagerDate = manager.UpdatedAt // Assuming this represents promotion date
            };
        }

        public async Task<IEnumerable<EmployeeBasicDTO>> GetUnassignedEmployeesAsync()
        {
            var unassignedUsers = await _managerTeamRepository.GetUnassignedEmployeesAsync();
            
            return unassignedUsers.Select(u => new EmployeeBasicDTO
            {
                UserId = u.UserId,
                FullName = u.FullName,
                Email = u.Email,
                DepartmentName = u.Department?.Name,
                DesignationTitle = u.Designation?.Title,
                AssignedDate = DateTime.MinValue,
                ManagerNames = new List<string>()
            });
        }

        public async Task<IEnumerable<ManagerWithTeamDTO>> GetAllManagersWithTeamsAsync()
        {
            var managers = await _managerTeamRepository.GetManagersWithTeamCountAsync();
            var result = new List<ManagerWithTeamDTO>();

            foreach (var manager in managers)
            {
                var teamAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(manager.UserId);
                var teamMembers = teamAssignments.Select(ta => new EmployeeBasicDTO
                {
                    UserId = ta.Employee.UserId,
                    FullName = ta.Employee.FullName,
                    Email = ta.Employee.Email,
                    DepartmentName = ta.Employee.Department?.Name,
                    DesignationTitle = ta.Employee.Designation?.Title,
                    AssignedDate = ta.AssignedDate,
                    ManagerNames = new List<string> { manager.FullName }
                }).ToList();

                result.Add(new ManagerWithTeamDTO
                {
                    UserId = manager.UserId,
                    FullName = manager.FullName,
                    Email = manager.Email,
                    DepartmentName = manager.Department?.Name,
                    DesignationTitle = manager.Designation?.Title,
                    TotalEmployees = teamMembers.Count,
                    TeamMembers = teamMembers,
                    PromotedToManagerDate = manager.UpdatedAt
                });
            }

            return result;
        }

        public async Task<IEnumerable<EmployeeBasicDTO>> GetEmployeesByManagerAsync(int managerId)
        {
            var teamAssignments = await _managerTeamRepository.GetTeamByManagerIdAsync(managerId);
            var manager = await _userRepository.GetUserByIdAsync(managerId);

            return teamAssignments.Select(ta => new EmployeeBasicDTO
            {
                UserId = ta.Employee.UserId,
                FullName = ta.Employee.FullName,
                Email = ta.Employee.Email,
                DepartmentName = ta.Employee.Department?.Name,
                DesignationTitle = ta.Employee.Designation?.Title,
                AssignedDate = ta.AssignedDate,
                ManagerNames = new List<string> { manager?.FullName ?? "Unknown" }
            });
        }

        public async Task<IEnumerable<string>> GetManagerNamesByEmployeeAsync(int employeeId)
        {
            var managerAssignments = await _managerTeamRepository.GetManagersByEmployeeIdAsync(employeeId);
            return managerAssignments.Select(ma => ma.Manager.FullName);
        }

        public async Task<bool> ReassignEmployeeAsync(int employeeId, int fromManagerId, int toManagerId, int adminId, string? notes)
        {
            // Validation
            if (employeeId <= 0 || fromManagerId <= 0 || toManagerId <= 0 || adminId <= 0)
                throw new ArgumentException("All IDs must be valid positive numbers.");

            if (fromManagerId == toManagerId)
                throw new ArgumentException("Source and destination managers cannot be the same.");

            // Find existing assignment
            var existingAssignment = await _managerTeamRepository.GetTeamByManagerIdAsync(fromManagerId);
            var assignment = existingAssignment.FirstOrDefault(ea => ea.EmployeeId == employeeId && ea.IsActive);
            
            if (assignment == null)
                throw new ArgumentException("Employee is not assigned to the specified manager.");

            // Deactivate old assignment
            await _managerTeamRepository.DeactivateTeamAssignmentAsync(assignment.ManagerTeamId, "Reassigned to another manager");

            // Create new assignment
            var newAssignment = new ManagerTeam
            {
                ManagerId = toManagerId,
                EmployeeId = employeeId,
                AssignedByAdminId = adminId,
                Notes = notes ?? "Reassigned from another manager"
            };

            await _managerTeamRepository.CreateTeamAssignmentAsync(newAssignment);

            // Send reassignment emails
            try
            {
                var employee = await _userRepository.GetUserByIdAsync(employeeId);
                var newManager = await _userRepository.GetUserByIdAsync(toManagerId);
                
                if (employee != null && newManager != null)
                {
                    await _emailService.SendTeamReassignmentEmailAsync(
                        employee.Email,
                        employee.FullName,
                        newManager.FullName
                    );
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send reassignment email: {ex.Message}");
            }

            return true;
        }

        // Helper methods
        private static UserDTO MapToUserDTO(User user)
        {
            return new UserDTO
            {
                UserId = user.UserId,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role.ToString(),
                IsActive = user.IsActive,
                IsTemporaryPassword = user.IsTemporaryPassword,
                DepartmentName = user.Department?.Name,
                DesignationTitle = user.Designation?.Title,
                CreatedAt = user.CreatedAt
            };
        }

        private static ManagerTeamDTO MapToManagerTeamDTO(ManagerTeam managerTeam)
        {
            return new ManagerTeamDTO
            {
                ManagerTeamId = managerTeam.ManagerTeamId,
                ManagerId = managerTeam.ManagerId,
                ManagerName = managerTeam.Manager?.FullName ?? "Unknown",
                ManagerEmail = managerTeam.Manager?.Email ?? "Unknown",
                EmployeeId = managerTeam.EmployeeId,
                EmployeeName = managerTeam.Employee?.FullName ?? "Unknown",
                EmployeeEmail = managerTeam.Employee?.Email ?? "Unknown",
                AssignedDate = managerTeam.AssignedDate,
                UnassignedDate = managerTeam.UnassignedDate,
                IsActive = managerTeam.IsActive,
                Notes = managerTeam.Notes,
                AssignedByAdmin = managerTeam.AssignedByAdmin?.FullName ?? "Unknown"
            };
        }
    }
}
