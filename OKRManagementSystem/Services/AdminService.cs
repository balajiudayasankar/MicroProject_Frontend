using System.Text;
using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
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
        private readonly IProgressUpdateRepository _progressUpdateRepository;
        private readonly INotificationService _notificationService;
        private readonly IAdminProgressRepository _adminProgressRepository;
        private readonly IEmailService _emailService;
        private readonly ApplicationDbContext _context;

        public AdminService(
            IUserRepository userRepository,
            IObjectiveRepository objectiveRepository,
            IKeyResultRepository keyResultRepository,
            IProgressUpdateRepository progressUpdateRepository,
            INotificationService notificationService,
            IAdminProgressRepository adminProgressRepository,
            IEmailService emailService,
            ApplicationDbContext context)
        {
            _userRepository = userRepository;
            _objectiveRepository = objectiveRepository;
            _keyResultRepository = keyResultRepository;
            _progressUpdateRepository = progressUpdateRepository;
            _notificationService = notificationService;
            _adminProgressRepository = adminProgressRepository;
            _emailService = emailService;
            _context = context;
        }

        // ALL EXISTING METHODS - UNCHANGED (keeping them exactly as they were)
        public async Task<IEnumerable<UserDTO>> GetAllUsersAsync()
        {
            var users = await _userRepository.GetAllUsersAsync();
            return users.Select(MapToUserDTO);
        }

        public async Task<UserDTO?> GetUserByIdAsync(int id)
        {
            if (id <= 0)
                throw new ArgumentException("User ID must be a positive number.");

            var user = await _userRepository.GetUserByIdAsync(id, includeInactive: true);
            if (user == null) return null;

            return MapToUserDTO(user);
        }

        public async Task<UserDTO> CreateUserAsync(CreateUserDTO createUserDto)
        {
            if (string.IsNullOrWhiteSpace(createUserDto.FullName))
                throw new ArgumentException("Full name is required.");
            if (string.IsNullOrWhiteSpace(createUserDto.Email))
                throw new ArgumentException("Email is required.");
            if (string.IsNullOrWhiteSpace(createUserDto.Password))
                throw new ArgumentException("Password is required.");

            if (createUserDto.FullName.Length < 2 || createUserDto.FullName.Length > 100)
                throw new ArgumentException("Full name must be between 2 and 100 characters.");
            if (!System.Text.RegularExpressions.Regex.IsMatch(createUserDto.FullName, @"^[a-zA-Z\s]+$"))
                throw new ArgumentException("Full name can only contain letters and spaces.");

            if (!System.Text.RegularExpressions.Regex.IsMatch(createUserDto.Email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                throw new ArgumentException("Invalid email format.");

            if (createUserDto.Password.Length < 6)
                throw new ArgumentException("Password must be at least 6 characters long.");
            if (!System.Text.RegularExpressions.Regex.IsMatch(createUserDto.Password, @"^\d+$"))
                throw new ArgumentException("Password must contain only numbers.");

            var existingUser = await _userRepository.GetUserByEmailAsync(createUserDto.Email);
            if (existingUser != null)
            {
                throw new ArgumentException("User with this email already exists");
            }

            if (!Enum.TryParse<Role>(createUserDto.Role, out var role))
            {
                throw new ArgumentException("Invalid role specified. Must be Admin, Manager, or Employee.");
            }

            if (createUserDto.DepartmentId.HasValue && createUserDto.DepartmentId.Value <= 0)
                throw new ArgumentException("Department ID must be a positive number if provided.");
            if (createUserDto.DesignationId.HasValue && createUserDto.DesignationId.Value <= 0)
                throw new ArgumentException("Designation ID must be a positive number if provided.");

            if (role == Role.Admin)
            {
                var adminCount = await _context.Users.CountAsync(u => u.Role == Role.Admin && u.IsActive);
                if (adminCount >= 5)
                    throw new ArgumentException("Maximum number of admin users (5) has been reached.");
            }

            var tempPassword = GenerateTemporaryPassword();
            var hashedPassword = BCrypt.Net.BCrypt.HashPassword(tempPassword);
            
            var user = new User
            {
                FullName = createUserDto.FullName.Trim(),
                Email = createUserDto.Email.ToLower().Trim(),
                PasswordHash = hashedPassword,
                Role = role,
                DepartmentId = createUserDto.DepartmentId,
                DesignationId = createUserDto.DesignationId,
                IsActive = true,
                IsTemporaryPassword = true
            };

            var createdUser = await _userRepository.CreateUserAsync(user);

            try
            {
                await _emailService.SendWelcomeEmailAsync(
                    createdUser.Email,
                    createdUser.FullName,
                    tempPassword
                );
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send welcome email: {ex.Message}");
            }

            return MapToUserDTO(createdUser);
        }

        public async Task<UserDTO?> UpdateUserAsync(int id, UpdateUserDTO updateUserDto)
        {
            if (id <= 0)
                throw new ArgumentException("User ID must be a positive number.");

            if (string.IsNullOrWhiteSpace(updateUserDto.FullName))
                throw new ArgumentException("Full name is required.");
            if (string.IsNullOrWhiteSpace(updateUserDto.Email))
                throw new ArgumentException("Email is required.");

            if (updateUserDto.FullName.Length < 2 || updateUserDto.FullName.Length > 100)
                throw new ArgumentException("Full name must be between 2 and 100 characters.");

            if (!System.Text.RegularExpressions.Regex.IsMatch(updateUserDto.Email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                throw new ArgumentException("Invalid email format.");

            var user = await _userRepository.GetUserByIdAsync(id, includeInactive: true);
            if (user == null) return null;

            var existingUserWithEmail = await _userRepository.GetUserByEmailAsync(updateUserDto.Email);
            if (existingUserWithEmail != null && existingUserWithEmail.UserId != id)
                throw new ArgumentException("Another user with this email already exists.");

            if (!Enum.TryParse<Role>(updateUserDto.Role, true, out var role))
            {
                throw new ArgumentException("Invalid role specified. Must be Admin, Manager, or Employee.");
            }

            user.FullName = updateUserDto.FullName.Trim();
            user.Email = updateUserDto.Email.ToLower().Trim();
            user.Role = role;
            user.IsActive = updateUserDto.IsActive;

            var updatedUser = await _userRepository.UpdateUserAsync(user);
            return MapToUserDTO(updatedUser);
        }

        public async Task<bool> DeleteUserAsync(int id)
        {
            if (id <= 0)
                throw new ArgumentException("User ID must be a positive number.");

            var user = await _userRepository.GetUserByIdAsync(id, includeInactive: true);
            if (user == null)
                throw new ArgumentException("User not found.");

            if (user.Role == Role.Admin)
            {
                var adminCount = await _context.Users.CountAsync(u => u.Role == Role.Admin && u.IsActive);
                if (adminCount <= 1)
                    throw new ArgumentException("Cannot delete the last admin user.");
            }

            var hasActiveObjectives = await _context.Objectives.AnyAsync(o =>
                (o.CreatedById == id || o.AssignedToId == id) &&
                o.Status == ObjectiveStatus.Active);

            if (hasActiveObjectives)
                throw new ArgumentException("Cannot delete user with active objectives. Please reassign or complete them first.");

            return await _userRepository.DeleteUserAsync(id);
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetAllObjectivesAsync()
        {
            var objectives = await _objectiveRepository.GetAllObjectivesAsync();
            return objectives.Select(MapToObjectiveDTO);
        }

        public async Task<ObjectiveDTO> CreateObjectiveAsync(CreateObjectiveDTO createObjectiveDto, int createdById)
        {
            if (string.IsNullOrWhiteSpace(createObjectiveDto.Title))
                throw new ArgumentException("Objective title is required.");
            if (string.IsNullOrWhiteSpace(createObjectiveDto.Description))
                throw new ArgumentException("Objective description is required.");

            if (createObjectiveDto.Title.Length < 5 || createObjectiveDto.Title.Length > 200)
                throw new ArgumentException("Objective title must be between 5 and 200 characters.");
            if (createObjectiveDto.Description.Length < 10 || createObjectiveDto.Description.Length > 1000)
                throw new ArgumentException("Objective description must be between 10 and 1000 characters.");

            if (createObjectiveDto.EndDate <= createObjectiveDto.StartDate)
                throw new ArgumentException("End date must be after start date.");
            if (createObjectiveDto.StartDate < DateTime.UtcNow.Date)
                throw new ArgumentException("Start date cannot be in the past.");

            var duration = createObjectiveDto.EndDate - createObjectiveDto.StartDate;
            if (duration.TotalDays < 7)
                throw new ArgumentException("Objective duration must be at least 7 days.");
            if (duration.TotalDays > 365)
                throw new ArgumentException("Objective duration cannot exceed 365 days.");

            if (createObjectiveDto.AssignedToId <= 0)
                throw new ArgumentException("Valid manager assignment is required.");

            var manager = await _userRepository.GetUserByIdAsync(createObjectiveDto.AssignedToId, includeInactive: true);
            if (manager == null || !manager.IsActive)
                throw new ArgumentException("Assigned manager not found or inactive.");
            if (manager.Role != Role.Manager)
                throw new ArgumentException("Objective can only be assigned to users with Manager role.");

            var conflictingObjectives = await _context.Objectives
                .Where(o => o.AssignedToId == createObjectiveDto.AssignedToId &&
                           o.Status == ObjectiveStatus.Active &&
                           ((createObjectiveDto.StartDate >= o.StartDate && createObjectiveDto.StartDate <= o.EndDate) ||
                            (createObjectiveDto.EndDate >= o.StartDate && createObjectiveDto.EndDate <= o.EndDate) ||
                            (createObjectiveDto.StartDate <= o.StartDate && createObjectiveDto.EndDate >= o.EndDate)))
                .CountAsync();

            if (conflictingObjectives > 0)
                throw new ArgumentException($"Manager already has {conflictingObjectives} active objective(s) in the specified date range.");

            if (!Enum.TryParse<OKRManagementSystem.Models.Priority>(createObjectiveDto.Priority, true, out var priority))
            {
                priority = Priority.Medium;
            }

            var objective = new Objective
            {
                Title = createObjectiveDto.Title.Trim(),
                Description = createObjectiveDto.Description.Trim(),
                Priority = priority,
                StartDate = createObjectiveDto.StartDate,
                EndDate = createObjectiveDto.EndDate,
                CreatedById = createdById,
                AssignedToId = createObjectiveDto.AssignedToId,
                Status = ObjectiveStatus.Planned
            };

            var created = await _objectiveRepository.CreateObjectiveAsync(objective);
            var loaded = await _objectiveRepository.GetObjectiveByIdAsync(created.ObjectiveId);

            var adminProgress = new AdminProgress
            {
                AdminId = createdById,
                ObjectiveId = loaded.ObjectiveId,
                Status = AdminProgressStatus.Pending
            };
            await _adminProgressRepository.CreateAdminProgressAsync(adminProgress);

            try
            {
                if (manager != null)
                {
                    await _emailService.SendObjectiveAssignmentEmailAsync(
                        manager.Email,
                        manager.FullName,
                        loaded.Title
                    );
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send assignment email: {ex.Message}");
            }

            return MapToObjectiveDTO(loaded);
        }

        public async Task<ObjectiveDTO?> UpdateObjectiveAsync(int id, UpdateObjectiveDTO updateObjectiveDto)
        {
            if (id <= 0)
                throw new ArgumentException("Objective ID must be a positive number.");

            if (string.IsNullOrWhiteSpace(updateObjectiveDto.Title))
                throw new ArgumentException("Objective title is required.");
            if (string.IsNullOrWhiteSpace(updateObjectiveDto.Description))
                throw new ArgumentException("Objective description is required.");

            if (updateObjectiveDto.Title.Length < 5 || updateObjectiveDto.Title.Length > 200)
                throw new ArgumentException("Objective title must be between 5 and 200 characters.");
            if (updateObjectiveDto.Description.Length < 10 || updateObjectiveDto.Description.Length > 1000)
                throw new ArgumentException("Objective description must be between 10 and 1000 characters.");

            if (updateObjectiveDto.EndDate <= updateObjectiveDto.StartDate)
                throw new ArgumentException("End date must be after start date.");

            var objective = await _objectiveRepository.GetObjectiveByIdAsync(id);
            if (objective == null) return null;

            objective.Title = updateObjectiveDto.Title.Trim();
            objective.Description = updateObjectiveDto.Description.Trim();
            objective.StartDate = updateObjectiveDto.StartDate;
            objective.EndDate = updateObjectiveDto.EndDate;

            var updatedObjective = await _objectiveRepository.UpdateObjectiveAsync(objective);
            return MapToObjectiveDTO(updatedObjective);
        }

        public async Task<bool> DeleteObjectiveAsync(int id)
        {
            if (id <= 0)
                throw new ArgumentException("Objective ID must be a positive number.");

            var objective = await _objectiveRepository.GetObjectiveByIdAsync(id);
            if (objective == null)
                throw new ArgumentException("Objective not found.");

            if (objective.Status == ObjectiveStatus.Active || objective.Status == ObjectiveStatus.Completed)
                throw new ArgumentException("Cannot delete active or completed objectives.");

            return await _objectiveRepository.DeleteObjectiveAsync(id);
        }

        public async Task<IEnumerable<AdminProgressDTO>> GetPendingObjectivesForApprovalAsync(int adminId)
        {
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            var pendingObjectives = await _adminProgressRepository.GetPendingObjectivesForAdminAsync(adminId);
            return pendingObjectives.Select(ap => new AdminProgressDTO
            {
                AdminProgressId = ap.AdminProgressId,
                ObjectiveId = ap.ObjectiveId,
                ObjectiveTitle = ap.Objective?.Title ?? "Unknown Objective",
                ManagerName = ap.Objective?.AssignedTo?.FullName ?? "Unknown Manager",
                Status = ap.Status.ToString(),
                Comments = ap.Comments,
                ApprovalDate = ap.ApprovalDate,
                CreatedAt = ap.CreatedAt,
                CompletionPercentage = CalculateObjectiveCompletion(ap.Objective)
            });
        }

        public async Task<bool> ApproveObjectiveAsync(int adminId, int objectiveId, string? comments)
        {
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");
            if (objectiveId <= 0)
                throw new ArgumentException("Objective ID must be a positive number.");

            if (!string.IsNullOrEmpty(comments) && comments.Length > 500)
                throw new ArgumentException("Comments cannot exceed 500 characters.");

            var adminProgress = await _adminProgressRepository.GetAdminProgressByObjectiveAsync(adminId, objectiveId);
            if (adminProgress == null) return false;

            if (adminProgress.Status != AdminProgressStatus.Pending)
                throw new ArgumentException("Objective has already been processed.");

            adminProgress.Status = AdminProgressStatus.Approved;
            adminProgress.Comments = comments?.Trim();
            adminProgress.ApprovalDate = DateTime.UtcNow;

            await _adminProgressRepository.UpdateAdminProgressAsync(adminProgress);

            try
            {
                if (adminProgress.Objective?.AssignedTo != null)
                {
                    await _emailService.SendObjectiveApprovalEmailAsync(
                        adminProgress.Objective.AssignedTo.Email,
                        adminProgress.Objective.AssignedTo.FullName,
                        adminProgress.Objective.Title,
                        true,
                        comments
                    );
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send approval email: {ex.Message}");
            }

            return true;
        }

        public async Task<bool> RequestObjectiveRevisionAsync(int adminId, int objectiveId, string? comments)
        {
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");
            if (objectiveId <= 0)
                throw new ArgumentException("Objective ID must be a positive number.");

            if (string.IsNullOrWhiteSpace(comments))
                throw new ArgumentException("Comments are required when requesting revision.");
            if (comments.Length > 500)
                throw new ArgumentException("Comments cannot exceed 500 characters.");

            var adminProgress = await _adminProgressRepository.GetAdminProgressByObjectiveAsync(adminId, objectiveId);
            if (adminProgress == null) return false;

            if (adminProgress.Status != AdminProgressStatus.Pending)
                throw new ArgumentException("Objective has already been processed.");

            adminProgress.Status = AdminProgressStatus.NeedsRevision;
            adminProgress.Comments = comments.Trim();
            adminProgress.ApprovalDate = DateTime.UtcNow;

            await _adminProgressRepository.UpdateAdminProgressAsync(adminProgress);

            try
            {
                if (adminProgress.Objective?.AssignedTo != null)
                {
                    await _emailService.SendObjectiveApprovalEmailAsync(
                        adminProgress.Objective.AssignedTo.Email,
                        adminProgress.Objective.AssignedTo.FullName,
                        adminProgress.Objective.Title,
                        false,
                        comments
                    );
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send revision email: {ex.Message}");
            }

            return true;
        }

        public async Task<IEnumerable<ObjectiveDTO>> SearchObjectivesAsync(string query)
        {
            if (string.IsNullOrWhiteSpace(query))
                throw new ArgumentException("Search query cannot be empty.");
            if (query.Length < 2)
                throw new ArgumentException("Search query must be at least 2 characters long.");
            if (query.Length > 100)
                throw new ArgumentException("Search query cannot exceed 100 characters.");

            var objectives = await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                    .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.Title.Contains(query) || o.Description.Contains(query))
                .ToListAsync();

            return objectives.Select(MapToObjectiveDTO);
        }

        public async Task<IEnumerable<HistoryItemDTO>> GetAdminHistoryAsync(int adminId)
        {
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            try
            {
                var history = new List<HistoryItemDTO>();

                var completedObjectives = await _context.Objectives
                    .Include(o => o.AssignedTo)
                    .Where(o => o.CreatedById == adminId && o.Status == ObjectiveStatus.Completed)
                    .ToListAsync();

                history.AddRange(completedObjectives.Select(o => new HistoryItemDTO
                {
                    Id = o.ObjectiveId,
                    Type = "Objective",
                    Title = o.Title,
                    Priority = o.Priority.ToString(),
                    Status = o.Status.ToString(),
                    CompletedDate = o.UpdatedAt,
                    CompletedBy = o.AssignedTo?.FullName ?? "Unknown",
                    CompletionPercentage = 100
                }));

                var adminObjectiveIds = await _context.Objectives
                    .Where(o => o.CreatedById == adminId)
                    .Select(o => o.ObjectiveId)
                    .ToListAsync();

                var completedKeyResults = await _context.KeyResults
                    .Include(kr => kr.AssignedTo)
                    .Include(kr => kr.Objective)
                    .Where(kr => adminObjectiveIds.Contains(kr.ObjectiveId) &&
                                kr.Status == KRStatus.Completed)
                    .ToListAsync();

                history.AddRange(completedKeyResults.Select(kr => new HistoryItemDTO
                {
                    Id = kr.KeyResultId,
                    Type = "KeyResult",
                    Title = kr.Title,
                    Priority = kr.Priority.ToString(),
                    Status = kr.Status.ToString(),
                    CompletedDate = kr.UpdatedAt,
                    CompletedBy = kr.AssignedTo?.FullName ?? "Unknown",
                    CompletionPercentage = kr.TargetValue > 0 ? (double)(kr.CurrentValue / kr.TargetValue) * 100 : 0
                }));

                return history.OrderByDescending(h => h.CompletedDate);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error fetching admin history: {ex.Message}");
                return new List<HistoryItemDTO>();
            }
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
                report.AppendLine($"Assigned To: {objective.AssignedTo?.FullName ?? "Unknown"}");
                report.AppendLine($"Start Date: {objective.StartDate:yyyy-MM-dd}");
                report.AppendLine($"End Date: {objective.EndDate:yyyy-MM-dd}");
                if (objective.KeyResults?.Any() == true)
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

        public async Task<byte[]> GenerateFilteredReportAsync(DateTime? startDate = null, DateTime? endDate = null)
        {
            if (startDate.HasValue && endDate.HasValue && endDate < startDate)
                throw new ArgumentException("End date must be on or after start date.");

            var objectives = await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                    .ThenInclude(kr => kr.AssignedTo)
                .Where(o => (!startDate.HasValue || o.StartDate >= startDate.Value) &&
                           (!endDate.HasValue || o.EndDate <= endDate.Value))
                .ToListAsync();

            var csv = new StringBuilder();
            csv.AppendLine("Objective ID,Title,Description,Priority,Start Date,End Date,Created By,Assigned To,Status,Created At");

            foreach (var objective in objectives)
            {
                csv.AppendLine($"{objective.ObjectiveId}," +
                              $"\"{objective.Title}\"," +
                              $"\"{objective.Description}\"," +
                              $"{objective.Priority}," +
                              $"{objective.StartDate:yyyy-MM-dd}," +
                              $"{objective.EndDate:yyyy-MM-dd}," +
                              $"\"{objective.CreatedBy?.FullName ?? "Unknown"}\"," +
                              $"\"{objective.AssignedTo?.FullName ?? "Unknown"}\"," +
                              $"{objective.Status}," +
                              $"{objective.CreatedAt:yyyy-MM-dd HH:mm:ss}");

                if (objective.KeyResults?.Any() == true)
                {
                    csv.AppendLine(",Key Result ID,Title,Target Type,Target Value,Current Value,Assigned To,Status,Created At");
                    foreach (var kr in objective.KeyResults)
                    {
                        csv.AppendLine($"," +
                                      $"{kr.KeyResultId}," +
                                      $"\"{kr.Title}\"," +
                                      $"{kr.TargetType}," +
                                      $"{kr.TargetValue}," +
                                      $"{kr.CurrentValue}," +
                                      $"\"{kr.AssignedTo?.FullName ?? "Unknown"}\"," +
                                      $"{kr.Status}," +
                                      $"{kr.CreatedAt:yyyy-MM-dd HH:mm:ss}");
                    }
                }
                csv.AppendLine();
            }

            return Encoding.UTF8.GetBytes(csv.ToString());
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetFilteredObjectivesAsync(
            DateTime? startDate, DateTime? endDate, string? searchTitle, string? status, int page, int pageSize)
        {
            var query = _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .AsQueryable();

            if (startDate.HasValue)
            {
                query = query.Where(o => o.StartDate >= startDate.Value);
            }

            if (endDate.HasValue)
            {
                query = query.Where(o => o.EndDate <= endDate.Value);
            }

            if (!string.IsNullOrWhiteSpace(searchTitle))
            {
                var searchTerm = searchTitle.Trim().ToLower();
                query = query.Where(o => o.Title.ToLower().Contains(searchTerm) || 
                                        o.Description.ToLower().Contains(searchTerm));
            }

            if (!string.IsNullOrWhiteSpace(status) && Enum.TryParse<ObjectiveStatus>(status, true, out var statusEnum))
            {
                query = query.Where(o => o.Status == statusEnum);
            }

            var objectives = await query
                .OrderByDescending(o => o.CreatedAt)
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return objectives.Select(MapToObjectiveDTO);
        }

        public async Task<int> GetFilteredObjectivesCountAsync(
            DateTime? startDate, DateTime? endDate, string? searchTitle, string? status)
        {
            var query = _context.Objectives.AsQueryable();

            if (startDate.HasValue)
            {
                query = query.Where(o => o.StartDate >= startDate.Value);
            }

            if (endDate.HasValue)
            {
                query = query.Where(o => o.EndDate <= endDate.Value);
            }

            if (!string.IsNullOrWhiteSpace(searchTitle))
            {
                var searchTerm = searchTitle.Trim().ToLower();
                query = query.Where(o => o.Title.ToLower().Contains(searchTerm) || 
                                        o.Description.ToLower().Contains(searchTerm));
            }

            if (!string.IsNullOrWhiteSpace(status) && Enum.TryParse<ObjectiveStatus>(status, true, out var statusEnum))
            {
                query = query.Where(o => o.Status == statusEnum);
            }

            return await query.CountAsync();
        }

        // NEW: Manager completion approval workflow methods
        public async Task<IEnumerable<ObjectiveDTO>> GetObjectivesPendingManagerCompletionApprovalAsync()
        {
            var pendingObjectives = await _objectiveRepository.GetObjectivesPendingAdminApprovalAsync();
            return pendingObjectives.Select(MapToObjectiveDTO);
        }

        public async Task<bool> ApproveManagerObjectiveCompletionAsync(int objectiveId, int adminId, bool isApproved, string approvalNotes)
        {
            // Validation
            if (objectiveId <= 0)
                throw new ArgumentException("Objective ID must be a positive number.");
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            if (!string.IsNullOrEmpty(approvalNotes) && approvalNotes.Length > 500)
                throw new ArgumentException("Approval notes cannot exceed 500 characters.");

            // Verify admin exists and is active
            var admin = await _userRepository.GetUserByIdAsync(adminId);
            if (admin == null || !admin.IsActive || admin.Role != Role.Admin)
                throw new ArgumentException("Invalid admin user.");

            try
            {
                var success = await _objectiveRepository.ApproveObjectiveCompletionAsync(objectiveId, isApproved, approvalNotes);

                if (success)
                {
                    var objective = await _objectiveRepository.GetObjectiveByIdAsync(objectiveId);
                    if (objective?.AssignedTo != null)
                    {
                        // Send email notification to manager
                        try
                        {
                            await _emailService.SendObjectiveApprovalEmailAsync(
                                objective.AssignedTo.Email,
                                objective.AssignedTo.FullName,
                                objective.Title,
                                isApproved,
                                approvalNotes
                            );
                        }
                        catch (Exception ex)
                        {
                            Console.WriteLine($"Failed to send completion approval email: {ex.Message}");
                        }
                    }
                }

                return success;
            }
            catch (InvalidOperationException)
            {
                throw; // Re-throw validation exceptions
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException($"Failed to process objective completion approval: {ex.Message}");
            }
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetCompletedObjectivesForAdminAsync(int adminId)
        {
            // Validation
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            var completedObjectives = await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.AssignedTo)
                .Where(o => o.CreatedById == adminId && o.IsAdminApproved && o.Status == ObjectiveStatus.Completed)
                .OrderByDescending(o => o.UpdatedAt)
                .ToListAsync();

            return completedObjectives.Select(MapToObjectiveDTO);
        }

        // NEW: Enhanced progress tracking methods
        public async Task<bool> ApproveProgressUpdateWithObjectiveImpactAsync(int progressUpdateId, int adminId, string? comments)
        {
            // Validation
            if (progressUpdateId <= 0)
                throw new ArgumentException("Progress update ID must be a positive number.");
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            var progressUpdate = await _progressUpdateRepository.GetProgressUpdateByIdAsync(progressUpdateId);
            if (progressUpdate == null)
                throw new ArgumentException("Progress update not found.");

            if (progressUpdate.Status != UpdateStatus.Pending)
                throw new ArgumentException("Progress update is not pending approval.");

            var keyResult = await _keyResultRepository.GetKeyResultByIdAsync(progressUpdate.KeyResultId);
            if (keyResult == null)
                throw new ArgumentException("Associated key result not found.");

            try
            {
                // Approve the progress update
                progressUpdate.Status = UpdateStatus.Approved;
                progressUpdate.ApprovedById = adminId;
                progressUpdate.ApprovalDate = DateTime.UtcNow;

                if (!string.IsNullOrEmpty(comments))
                {
                    progressUpdate.Comments = comments;
                }

                // Update key result progress
                var allUpdatesForKR = await _progressUpdateRepository.GetProgressUpdatesByKeyResultAsync(progressUpdate.KeyResultId);
                var approvedUpdates = allUpdatesForKR.Where(pu => pu.Status == UpdateStatus.Approved || pu.ProgressUpdateId == progressUpdateId);
                var totalApprovedValue = approvedUpdates.Sum(pu => pu.CurrentValue);

                keyResult.CurrentValue = totalApprovedValue;

                if (keyResult.CurrentValue >= keyResult.TargetValue)
                {
                    keyResult.Status = KRStatus.Completed;
                }
                else if (keyResult.CurrentValue > 0)
                {
                    keyResult.Status = KRStatus.InProgress;
                }

                // Check if this affects manager's objective progress
                var objective = await _objectiveRepository.GetObjectiveByIdAsync(keyResult.ObjectiveId);
                if (objective != null)
                {
                    // Calculate overall objective progress
                    var allKeyResults = await _keyResultRepository.GetKeyResultsByObjectiveAsync(objective.ObjectiveId);
                    var completedKRs = allKeyResults.Count(kr => kr.Status == KRStatus.Completed);
                    var objectiveProgress = allKeyResults.Any() ? (double)completedKRs / allKeyResults.Count() * 100 : 0;

                    // Update objective status based on progress
                    if (objectiveProgress >= 100)
                    {
                        objective.Status = ObjectiveStatus.Active; // Ready for manager completion submission
                    }
                    else if (objectiveProgress > 0)
                    {
                        objective.Status = ObjectiveStatus.Active;
                    }

                    await _objectiveRepository.UpdateObjectiveAsync(objective);
                }

                await _progressUpdateRepository.UpdateProgressUpdateAsync(progressUpdate);
                await _keyResultRepository.UpdateKeyResultAsync(keyResult);

                // Send notification to employee
                try
                {
                    await _notificationService.NotifyProgressUpdateApprovalAsync(progressUpdateId, progressUpdate.UpdatedById, true);
                }
                catch (Exception ex)
                {
                    Console.WriteLine($"Failed to send progress approval notification: {ex.Message}");
                }

                return true;
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException($"Failed to approve progress update: {ex.Message}");
            }
        }

        public async Task<IEnumerable<ObjectiveDTO>> GetObjectivesRequiringAdminProgressApprovalAsync(int adminId)
        {
            // Validation
            if (adminId <= 0)
                throw new ArgumentException("Admin ID must be a positive number.");

            // Get objectives created by this admin that have pending progress updates
            var objectivesWithPendingProgress = await _context.Objectives
                .Include(o => o.CreatedBy)
                .Include(o => o.AssignedTo)
                .Include(o => o.KeyResults)
                .ThenInclude(kr => kr.ProgressUpdates)
                .Where(o => o.CreatedById == adminId && 
                           o.KeyResults.Any(kr => kr.ProgressUpdates.Any(pu => pu.Status == UpdateStatus.Pending)))
                .OrderByDescending(o => o.UpdatedAt)
                .ToListAsync();

            return objectivesWithPendingProgress.Select(MapToObjectiveDTO);
        }

        // Helper Methods - unchanged
        private static string GenerateTemporaryPassword()
        {
            var random = new Random();
            return random.Next(100000, 999999).ToString();
        }

        private UserDTO MapToUserDTO(User user)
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

        // UPDATED: Mapping method now includes new flags
        private static ObjectiveDTO MapToObjectiveDTO(Objective objective)
        {
            return new ObjectiveDTO
            {
                ObjectiveId = objective.ObjectiveId,
                Title = objective.Title ?? "Untitled",
                Description = objective.Description ?? "",
                Priority = objective.Priority.ToString(),
                StartDate = objective.StartDate,
                EndDate = objective.EndDate,
                CreatedBy = objective.CreatedBy?.FullName ?? "Unknown",
                AssignedTo = objective.AssignedTo?.FullName ?? "Unknown",
                Status = objective.Status.ToString(),
                IsManagerCompleted = objective.IsManagerCompleted, // NEW
                IsAdminApproved = objective.IsAdminApproved, // NEW
                CreatedAt = objective.CreatedAt,
                KeyResults = (objective.KeyResults ?? new List<KeyResult>())
                    .Select(kr => new KeyResultDTO
                    {
                        KeyResultId = kr.KeyResultId,
                        ObjectiveId = kr.ObjectiveId,
                        Title = kr.Title ?? "Untitled",
                        TargetType = kr.TargetType.ToString(),
                        TargetValue = kr.TargetValue,
                        CurrentValue = kr.CurrentValue,
                        AssignedTo = kr.AssignedTo?.FullName ?? "Unknown",
                        Status = kr.Status.ToString(),
                        CreatedAt = kr.CreatedAt
                    }).ToList()
            };
        }

        private static double CalculateObjectiveCompletion(Objective objective)
        {
            if (objective?.KeyResults == null || !objective.KeyResults.Any())
                return 0;

            var completedKRs = objective.KeyResults.Count(kr => kr.Status == KRStatus.Completed);
            return (double)completedKRs / objective.KeyResults.Count * 100;
        }
    }
}
