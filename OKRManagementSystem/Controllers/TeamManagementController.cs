// Controllers/TeamManagementController.cs
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;
using System.Security.Claims;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize(Roles = "Admin")]
    public class TeamManagementController : ControllerBase
    {
        private readonly ITeamManagementService _teamManagementService;

        public TeamManagementController(ITeamManagementService teamManagementService)
        {
            _teamManagementService = teamManagementService;
        }

        // ==========================================
        // TEAM OVERVIEW & STATISTICS
        // ==========================================

        /// <summary>
        /// Get complete team overview with managers, employees, and assignments
        /// </summary>
        [HttpGet("overview")]
        public async Task<ActionResult<TeamOverviewDTO>> GetTeamOverview()
        {
            try
            {
                var overview = await _teamManagementService.GetTeamOverviewAsync();
                return Ok(overview);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team overview", details = ex.Message });
            }
        }

        /// <summary>
        /// Get all managers with their team information
        /// </summary>
        [HttpGet("managers")]
        public async Task<ActionResult<IEnumerable<ManagerWithTeamDTO>>> GetAllManagersWithTeams()
        {
            try
            {
                var managers = await _teamManagementService.GetAllManagersWithTeamsAsync();
                return Ok(managers);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch managers", details = ex.Message });
            }
        }

        /// <summary>
        /// Get specific manager with their team details
        /// </summary>
        [HttpGet("managers/{managerId}")]
        public async Task<ActionResult<ManagerWithTeamDTO>> GetManagerWithTeam(int managerId)
        {
            // Validation
            if (managerId <= 0)
                return BadRequest(new { message = "Valid manager ID is required." });

            try
            {
                var manager = await _teamManagementService.GetManagerWithTeamAsync(managerId);
                if (manager == null)
                    return NotFound(new { message = "Manager not found or not authorized." });

                return Ok(manager);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch manager details", details = ex.Message });
            }
        }

        /// <summary>
        /// Get all unassigned employees
        /// </summary>
        [HttpGet("employees/unassigned")]
        public async Task<ActionResult<IEnumerable<EmployeeBasicDTO>>> GetUnassignedEmployees()
        {
            try
            {
                var employees = await _teamManagementService.GetUnassignedEmployeesAsync();
                return Ok(employees);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch unassigned employees", details = ex.Message });
            }
        }

        /// <summary>
        /// Get employees under a specific manager
        /// </summary>
        [HttpGet("managers/{managerId}/employees")]
        public async Task<ActionResult<IEnumerable<EmployeeBasicDTO>>> GetEmployeesByManager(int managerId)
        {
            // Validation
            if (managerId <= 0)
                return BadRequest(new { message = "Valid manager ID is required." });

            try
            {
                var employees = await _teamManagementService.GetEmployeesByManagerAsync(managerId);
                return Ok(employees);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team members", details = ex.Message });
            }
        }

        /// <summary>
        /// Get manager names for a specific employee
        /// </summary>
        [HttpGet("employees/{employeeId}/managers")]
        public async Task<ActionResult<IEnumerable<string>>> GetManagersByEmployee(int employeeId)
        {
            // Validation
            if (employeeId <= 0)
                return BadRequest(new { message = "Valid employee ID is required." });

            try
            {
                var managerNames = await _teamManagementService.GetManagerNamesByEmployeeAsync(employeeId);
                return Ok(managerNames);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch employee managers", details = ex.Message });
            }
        }

        // ==========================================
        // ROLE MANAGEMENT
        // ==========================================

        /// <summary>
        /// Promote an employee to manager role
        /// </summary>
        [HttpPost("promote-to-manager")]
        public async Task<ActionResult<UserDTO>> PromoteEmployeeToManager([FromBody] CreateManagerDTO createManagerDto)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            // Validation
            if (createManagerDto.UserId <= 0)
                return BadRequest(new { message = "Valid user ID is required." });

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                    return Unauthorized(new { message = "Invalid admin token." });

                var promotedUser = await _teamManagementService.PromoteEmployeeToManagerAsync(
                    createManagerDto.UserId, 
                    adminId, 
                    createManagerDto.Notes
                );

                return Ok(new 
                { 
                    message = "Employee promoted to manager successfully", 
                    user = promotedUser 
                });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to promote employee", details = ex.Message });
            }
        }

        /// <summary>
        /// Demote a manager to employee role
        /// </summary>
        [HttpPost("demote-to-employee/{managerId}")]
        public async Task<ActionResult<UserDTO>> DemoteManagerToEmployee(int managerId, [FromBody] UnassignEmployeeDTO demoteDto)
        {
            // Validation
            if (managerId <= 0)
                return BadRequest(new { message = "Valid manager ID is required." });

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                    return Unauthorized(new { message = "Invalid admin token." });

                var demotedUser = await _teamManagementService.DemoteManagerToEmployeeAsync(
                    managerId, 
                    adminId, 
                    demoteDto.Reason
                );

                return Ok(new 
                { 
                    message = "Manager demoted to employee successfully", 
                    user = demotedUser 
                });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to demote manager", details = ex.Message });
            }
        }

        // ==========================================
        // TEAM ASSIGNMENTS
        // ==========================================

        /// <summary>
        /// Assign multiple employees to a manager
        /// </summary>
        [HttpPost("assign-employees")]
        public async Task<ActionResult<IEnumerable<ManagerTeamDTO>>> AssignEmployeesToManager([FromBody] AssignEmployeeToManagerDTO assignDto)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            // Validation
            if (assignDto.ManagerId <= 0)
                return BadRequest(new { message = "Valid manager ID is required." });

            if (!assignDto.EmployeeIds.Any())
                return BadRequest(new { message = "At least one employee must be selected." });

            if (assignDto.EmployeeIds.Any(id => id <= 0))
                return BadRequest(new { message = "All employee IDs must be valid positive numbers." });

            if (assignDto.EmployeeIds.Count > 50)
                return BadRequest(new { message = "Cannot assign more than 50 employees at once." });

            // Check for duplicates
            if (assignDto.EmployeeIds.Count != assignDto.EmployeeIds.Distinct().Count())
                return BadRequest(new { message = "Duplicate employee IDs are not allowed." });

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                    return Unauthorized(new { message = "Invalid admin token." });

                var assignments = await _teamManagementService.AssignEmployeesToManagerAsync(assignDto, adminId);

                return Ok(new 
                { 
                    message = $"Successfully assigned {assignments.Count()} employee(s) to manager", 
                    assignments = assignments 
                });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to assign employees", details = ex.Message });
            }
        }

        /// <summary>
        /// Unassign an employee from a manager
        /// </summary>
        [HttpPost("unassign-employee/{managerTeamId}")]
        public async Task<ActionResult> UnassignEmployeeFromManager(int managerTeamId, [FromBody] UnassignEmployeeDTO unassignDto)
        {
            // Validation
            if (managerTeamId <= 0)
                return BadRequest(new { message = "Valid manager team ID is required." });

            try
            {
                var result = await _teamManagementService.UnassignEmployeeFromManagerAsync(managerTeamId, unassignDto.Reason);

                if (!result)
                    return NotFound(new { message = "Team assignment not found or already inactive." });

                return Ok(new { message = "Employee unassigned successfully" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to unassign employee", details = ex.Message });
            }
        }

        /// <summary>
        /// Reassign an employee from one manager to another
        /// </summary>
        [HttpPost("reassign-employee")]
        public async Task<ActionResult> ReassignEmployee([FromBody] ReassignEmployeeDTO reassignDto)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            // Validation
            if (reassignDto.EmployeeId <= 0)
                return BadRequest(new { message = "Valid employee ID is required." });

            if (reassignDto.FromManagerId <= 0)
                return BadRequest(new { message = "Valid source manager ID is required." });

            if (reassignDto.ToManagerId <= 0)
                return BadRequest(new { message = "Valid destination manager ID is required." });

            if (reassignDto.FromManagerId == reassignDto.ToManagerId)
                return BadRequest(new { message = "Source and destination managers cannot be the same." });

            try
            {
                var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
                    return Unauthorized(new { message = "Invalid admin token." });

                var result = await _teamManagementService.ReassignEmployeeAsync(
                    reassignDto.EmployeeId,
                    reassignDto.FromManagerId,
                    reassignDto.ToManagerId,
                    adminId,
                    reassignDto.Notes
                );

                if (!result)
                    return BadRequest(new { message = "Reassignment failed. Please check the employee-manager relationship." });

                return Ok(new { message = "Employee reassigned successfully" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to reassign employee", details = ex.Message });
            }
        }
    }
}
