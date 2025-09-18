using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Services.Interfaces;
using System.Security.Claims;
using System.Text;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize(Roles = "Admin")]
    public class AdminController : ControllerBase
    {
        private readonly IAdminService _adminService;
        private readonly ApplicationDbContext _context;

        public AdminController(IAdminService adminService, ApplicationDbContext context)
        {
            _adminService = adminService;
            _context = context;
        }

        // ALL EXISTING METHODS - UNCHANGED (keeping all existing functionality)
        [HttpGet("users")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetAllUsers()
        {
            try
            {
                var users = await _adminService.GetAllUsersAsync();
                return Ok(users);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch users", details = ex.Message });
            }
        }

        [HttpGet("users/by-role/{roleName}")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetUsersByRole(string roleName)
        {
            try
            {
                if (!Enum.TryParse<Role>(roleName, true, out var role))
                    return BadRequest("Invalid role specified.");

                var users = await _context.Users
                    .Include(u => u.Department)
                    .Include(u => u.Designation)
                    .Where(u => u.Role == role && u.IsActive)
                    .Select(u => new UserDTO
                    {
                        UserId = u.UserId,
                        FullName = u.FullName,
                        Email = u.Email,
                        Role = u.Role.ToString(),
                        DepartmentName = u.Department != null ? u.Department.Name : null,
                        DesignationTitle = u.Designation != null ? u.Designation.Title : null,
                        IsActive = u.IsActive,
                        CreatedAt = u.CreatedAt
                    })
                    .ToListAsync();

                return Ok(users);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch users by role", details = ex.Message });
            }
        }

        [HttpGet("users/{id}")]
        public async Task<ActionResult<UserDTO>> GetUser(int id)
        {
            try
            {
                var user = await _adminService.GetUserByIdAsync(id);
                if (user == null)
                {
                    return NotFound();
                }
                return Ok(user);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch user", details = ex.Message });
            }
        }

        [HttpPost("users")]
        public async Task<ActionResult<UserDTO>> CreateUser([FromBody] CreateUserDTO createUserDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var user = await _adminService.CreateUserAsync(createUserDto);
                return CreatedAtAction(nameof(GetUser), new { id = user.UserId }, user);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to create user", details = ex.Message });
            }
        }

        [HttpPut("users/{id}")]
        public async Task<ActionResult<UserDTO>> UpdateUser(int id, [FromBody] UpdateUserDTO updateUserDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var user = await _adminService.UpdateUserAsync(id, updateUserDto);
                if (user == null)
                {
                    return NotFound();
                }
                return Ok(user);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to update user", details = ex.Message });
            }
        }

        [HttpDelete("users/{id}")]
        public async Task<ActionResult> DeleteUser(int id)
        {
            try
            {
                var result = await _adminService.DeleteUserAsync(id);
                if (!result)
                {
                    return NotFound();
                }
                return NoContent();
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to delete user", details = ex.Message });
            }
        }

        [HttpGet("objectives")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetAllObjectives()
        {
            try
            {
                var objectives = await _adminService.GetAllObjectivesAsync();
                return Ok(objectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objectives", details = ex.Message });
            }
        }

        [HttpPost("objectives")]
        public async Task<ActionResult<ObjectiveDTO>> CreateObjective([FromBody] CreateObjectiveDTO createObjectiveDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var objective = await _adminService.CreateObjectiveAsync(createObjectiveDto, adminId);
                return CreatedAtAction(nameof(GetAllObjectives), new { id = objective.ObjectiveId }, objective);
            }
            catch (Exception ex)
            {
                Console.Error.WriteLine($"CreateObjective failed: {ex}");
                return StatusCode(500, new { message = "Failed to create objective", details = ex.Message });
            }
        }

        [HttpPut("objectives/{id}")]
        public async Task<ActionResult<ObjectiveDTO>> UpdateObjective(int id, [FromBody] UpdateObjectiveDTO updateObjectiveDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var objective = await _adminService.UpdateObjectiveAsync(id, updateObjectiveDto);
                if (objective == null)
                {
                    return NotFound();
                }
                return Ok(objective);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to update objective", details = ex.Message });
            }
        }

        [HttpDelete("objectives/{id}")]
        public async Task<ActionResult> DeleteObjective(int id)
        {
            try
            {
                var result = await _adminService.DeleteObjectiveAsync(id);
                if (!result)
                {
                    return NotFound();
                }
                return NoContent();
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to delete objective", details = ex.Message });
            }
        }

        [HttpGet("progress/pending")]
        public async Task<ActionResult<IEnumerable<AdminProgressDTO>>> GetPendingObjectives()
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var pendingObjectives = await _adminService.GetPendingObjectivesForApprovalAsync(adminId);
                return Ok(pendingObjectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch pending objectives", details = ex.Message });
            }
        }

        [HttpPost("progress/objectives/{objectiveId}/approve")]
        public async Task<ActionResult> ApproveObjective(int objectiveId, [FromBody] ApproveObjectiveDTO approveDto)
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var result = await _adminService.ApproveObjectiveAsync(adminId, objectiveId, approveDto.Comments);
                if (!result)
                {
                    return NotFound("Objective not found or already processed");
                }
                return Ok(new { message = "Objective approved successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to approve objective", details = ex.Message });
            }
        }

        [HttpPost("progress/objectives/{objectiveId}/revision")]
        public async Task<ActionResult> RequestRevision(int objectiveId, [FromBody] ApproveObjectiveDTO revisionDto)
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var result = await _adminService.RequestObjectiveRevisionAsync(adminId, objectiveId, revisionDto.Comments);
                if (!result)
                {
                    return NotFound("Objective not found or already processed");
                }
                return Ok(new { message = "Revision requested successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to request revision", details = ex.Message });
            }
        }

        [HttpGet("objectives/search")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> SearchObjectives([FromQuery] string query)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(query))
                {
                    return BadRequest("Search query cannot be empty");
                }

                var objectives = await _adminService.SearchObjectivesAsync(query);
                return Ok(objectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to search objectives", details = ex.Message });
            }
        }

        [HttpGet("departments")]
        public async Task<ActionResult<IEnumerable<Department>>> GetDepartments()
        {
            try
            {
                var departments = await _context.Departments.Where(d => d.IsActive).ToListAsync();
                return Ok(departments);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch departments", details = ex.Message });
            }
        }

        [HttpGet("designations")]
        public async Task<ActionResult<IEnumerable<Designation>>> GetDesignations()
        {
            try
            {
                var designations = await _context.Designations.Where(d => d.IsActive).ToListAsync();
                return Ok(designations);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch designations", details = ex.Message });
            }
        }

        [HttpGet("history")]
        public async Task<ActionResult<IEnumerable<HistoryItemDTO>>> GetAdminHistory()
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var history = await _adminService.GetAdminHistoryAsync(adminId);
                return Ok(history);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch admin history", details = ex.Message });
            }
        }

        [HttpGet("reports")]
        public async Task<ActionResult> GenerateReport()
        {
            try
            {
                var reportData = await _adminService.GenerateReportAsync();
                return File(reportData, "text/plain", $"okr-report-{DateTime.UtcNow:yyyy-MM-dd}.txt");
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to generate report", details = ex.Message });
            }
        }

        [HttpGet("export/csv")]
        public async Task<ActionResult> ExportCSV([FromQuery] DateTime? startDate = null, [FromQuery] DateTime? endDate = null)
        {
            try
            {
                var csvData = await _adminService.GenerateFilteredReportAsync(startDate, endDate);
                var fileName = $"okr-report-{DateTime.UtcNow:yyyy-MM-dd-HH-mm-ss}.csv";

                return File(csvData, "text/csv", fileName);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to generate CSV report", details = ex.Message });
            }
        }

        [HttpGet("export/objectives-csv")]
        public async Task<ActionResult> ExportObjectivesCSV([FromQuery] DateTime? startDate = null, [FromQuery] DateTime? endDate = null)
        {
            try
            {
                var objectives = await _adminService.GetAllObjectivesAsync();

                if (startDate.HasValue || endDate.HasValue)
                {
                    objectives = objectives.Where(o =>
                        (!startDate.HasValue || DateTime.Parse(o.StartDate.ToString()) >= startDate.Value) &&
                        (!endDate.HasValue || DateTime.Parse(o.EndDate.ToString()) <= endDate.Value)
                    );
                }

                var csv = new StringBuilder();
                csv.AppendLine("Objective ID,Title,Description,Priority,Start Date,End Date,Created By,Assigned To,Status");

                foreach (var obj in objectives)
                {
                    csv.AppendLine($"{obj.ObjectiveId}," +
                                  $"\"{obj.Title}\"," +
                                  $"\"{obj.Description}\"," +
                                  $"\"{obj.Priority}\"," +
                                  $"{obj.StartDate:yyyy-MM-dd}," +
                                  $"{obj.EndDate:yyyy-MM-dd}," +
                                  $"\"{obj.CreatedBy}\"," +
                                  $"\"{obj.AssignedTo}\"," +
                                  $"{obj.Status}");

                    foreach (var kr in obj.KeyResults)
                    {
                        csv.AppendLine($"," +
                                      $"{kr.KeyResultId}," +
                                      $"\"{kr.Title}\"," +
                                      $"{kr.TargetType}," +
                                      $"{kr.TargetValue}," +
                                      $"{kr.CurrentValue}," +
                                      $"\"{kr.AssignedTo}\"," +
                                      $"{kr.Status}");
                    }
                    csv.AppendLine();
                }

                var csvData = Encoding.UTF8.GetBytes(csv.ToString());
                var fileName = $"objectives-export-{DateTime.UtcNow:yyyy-MM-dd}.csv";

                return File(csvData, "text/csv", fileName);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to export objectives", details = ex.Message });
            }
        }

        [HttpGet("team/overview")]
        public async Task<ActionResult<TeamOverviewDTO>> GetAdminTeamOverview()
        {
            try
            {
                var teamService = HttpContext.RequestServices.GetRequiredService<ITeamManagementService>();
                var overview = await teamService.GetTeamOverviewAsync();
                return Ok(overview);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team overview", details = ex.Message });
            }
        }

        [HttpGet("employees/promotion-eligible")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetPromotionEligibleEmployees()
        {
            try
            {
                var users = await _context.Users
                    .Include(u => u.Department)
                    .Include(u => u.Designation)
                    .Where(u => u.Role == Models.Role.Employee && u.IsActive)
                    .Select(u => new UserDTO
                    {
                        UserId = u.UserId,
                        FullName = u.FullName,
                        Email = u.Email,
                        Role = u.Role.ToString(),
                        DepartmentName = u.Department != null ? u.Department.Name : null,
                        DesignationTitle = u.Designation != null ? u.Designation.Title : null,
                        IsActive = u.IsActive,
                        CreatedAt = u.CreatedAt
                    })
                    .OrderBy(u => u.FullName)
                    .ToListAsync();

                return Ok(users);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch promotion eligible employees", details = ex.Message });
            }
        }

        [HttpGet("managers/demotion-eligible")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetDemotionEligibleManagers()
        {
            try
            {
                var teamService = HttpContext.RequestServices.GetRequiredService<ITeamManagementService>();
                
                var managersWithTeams = await teamService.GetAllManagersWithTeamsAsync();
                
                var eligibleManagers = managersWithTeams
                    .Where(m => m.TotalEmployees == 0)
                    .Select(m => new UserDTO
                    {
                        UserId = m.UserId,
                        FullName = m.FullName,
                        Email = m.Email,
                        Role = "Manager",
                        DepartmentName = m.DepartmentName,
                        DesignationTitle = m.DesignationTitle,
                        IsActive = true,
                        CreatedAt = m.PromotedToManagerDate
                    })
                    .OrderBy(u => u.FullName);

                return Ok(eligibleManagers);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch demotion eligible managers", details = ex.Message });
            }
        }

        [HttpPost("team/quick-assign")]
        public async Task<ActionResult> QuickAssignEmployee([FromBody] QuickAssignDTO quickAssignDto)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                    return Unauthorized();

                var teamService = HttpContext.RequestServices.GetRequiredService<ITeamManagementService>();
                
                var assignDto = new AssignEmployeeToManagerDTO
                {
                    ManagerId = quickAssignDto.ManagerId,
                    EmployeeIds = new List<int> { quickAssignDto.EmployeeId },
                    Notes = quickAssignDto.Notes
                };

                var assignments = await teamService.AssignEmployeesToManagerAsync(assignDto, adminId);

                return Ok(new { message = "Employee assigned successfully", assignment = assignments.First() });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to assign employee", details = ex.Message });
            }
        }

        [HttpGet("team/statistics")]
        public async Task<ActionResult<TeamStatisticsDTO>> GetTeamStatistics()
        {
            try
            {
                var teamService = HttpContext.RequestServices.GetRequiredService<ITeamManagementService>();
                var overview = await teamService.GetTeamOverviewAsync();

                var statistics = new TeamStatisticsDTO
                {
                    TotalManagers = overview.TotalManagers,
                    TotalEmployees = overview.TotalEmployees,
                    UnassignedEmployees = overview.UnassignedEmployees,
                    AssignedEmployees = overview.TotalEmployees - overview.UnassignedEmployees,
                    AverageTeamSize = overview.TotalManagers > 0 ?
                        (double)(overview.TotalEmployees - overview.UnassignedEmployees) / overview.TotalManagers : 0,
                    LargestTeamSize = overview.Managers.Any() ? overview.Managers.Max(m => m.TotalEmployees) : 0,
                    ManagersWithNoTeam = overview.Managers.Count(m => m.TotalEmployees == 0),
                    ManagersWithTeams = overview.Managers.Count(m => m.TotalEmployees > 0)
                };

                return Ok(statistics);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team statistics", details = ex.Message });
            }
        }

        [HttpGet("objectives/filter")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetFilteredObjectives(
            [FromQuery] DateTime? startDate = null,
            [FromQuery] DateTime? endDate = null,
            [FromQuery] string? searchTitle = null,
            [FromQuery] string? status = null,
            [FromQuery] int page = 1,
            [FromQuery] int pageSize = 10)
        {
            try
            {
                if (startDate.HasValue && endDate.HasValue && startDate > endDate)
                {
                    return BadRequest(new { message = "Start date cannot be later than end date." });
                }

                if (page < 1) page = 1;
                if (pageSize < 1 || pageSize > 100) pageSize = 10;

                var objectives = await _adminService.GetFilteredObjectivesAsync(
                    startDate, endDate, searchTitle, status, page, pageSize);

                var totalCount = await _adminService.GetFilteredObjectivesCountAsync(
                    startDate, endDate, searchTitle, status);

                var response = new
                {
                    objectives = objectives,
                    totalCount = totalCount,
                    currentPage = page,
                    pageSize = pageSize,
                    totalPages = (int)Math.Ceiling((double)totalCount / pageSize)
                };

                return Ok(response);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch filtered objectives", details = ex.Message });
            }
        }

        // NEW: MANAGER COMPLETION APPROVAL WORKFLOW ENDPOINTS

        /// <summary>
        /// Get objectives pending manager completion approval
        /// </summary>
        [HttpGet("objectives/pending-manager-completion")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetObjectivesPendingManagerCompletion()
        {
            try
            {
                var pendingObjectives = await _adminService.GetObjectivesPendingManagerCompletionApprovalAsync();
                return Ok(pendingObjectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objectives pending manager completion approval", details = ex.Message });
            }
        }

        /// <summary>
        /// Approve or reject manager's objective completion
        /// </summary>
        [HttpPost("objectives/{objectiveId}/approve-completion")]
        public async Task<ActionResult> ApproveManagerObjectiveCompletion(int objectiveId, [FromBody] ObjectiveApprovalDTO approvalDto)
        {
            if (objectiveId <= 0)
                return BadRequest(new { message = "Valid objective ID is required." });

            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var result = await _adminService.ApproveManagerObjectiveCompletionAsync(
                    objectiveId, adminId, approvalDto.IsApproved, approvalDto.ApprovalNotes);

                if (result)
                {
                    var action = approvalDto.IsApproved ? "approved" : "rejected";
                    return Ok(new { 
                        message = $"Manager objective completion {action} successfully",
                        objectiveId = objectiveId,
                        approved = approvalDto.IsApproved
                    });
                }

                return BadRequest(new { message = "Failed to process objective completion approval" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (InvalidOperationException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to process objective completion approval", details = ex.Message });
            }
        }

        /// <summary>
        /// Get completed objectives managed by this admin
        /// </summary>
        [HttpGet("objectives/completed")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetCompletedObjectives()
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var completedObjectives = await _adminService.GetCompletedObjectivesForAdminAsync(adminId);
                return Ok(completedObjectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch completed objectives", details = ex.Message });
            }
        }

        // NEW: ENHANCED PROGRESS TRACKING ENDPOINTS

        /// <summary>
        /// Approve progress update with objective impact calculation
        /// </summary>
        [HttpPost("progress-updates/{progressUpdateId}/approve-with-impact")]
        public async Task<ActionResult> ApproveProgressUpdateWithImpact(int progressUpdateId, [FromBody] ApproveProgressUpdateDTO approveDto)
        {
            if (progressUpdateId <= 0)
                return BadRequest(new { message = "Valid progress update ID is required." });

            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var result = await _adminService.ApproveProgressUpdateWithObjectiveImpactAsync(
                    progressUpdateId, adminId, approveDto.Comments);

                if (result)
                {
                    return Ok(new { 
                        message = "Progress update approved and objective progress updated successfully",
                        progressUpdateId = progressUpdateId
                    });
                }

                return BadRequest(new { message = "Failed to approve progress update" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (InvalidOperationException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to approve progress update", details = ex.Message });
            }
        }

        /// <summary>
        /// Get objectives requiring admin progress approval
        /// </summary>
        [HttpGet("objectives/requiring-progress-approval")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetObjectivesRequiringProgressApproval()
        {
            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                {
                    return Unauthorized();
                }

                var objectives = await _adminService.GetObjectivesRequiringAdminProgressApprovalAsync(adminId);
                return Ok(objectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objectives requiring progress approval", details = ex.Message });
            }
        }
    }

    // Additional DTOs for the new endpoints
    public class ApproveProgressUpdateDTO
    {
        public string? Comments { get; set; }
    }
}
