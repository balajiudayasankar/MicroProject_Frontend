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
    public class AdminController : ControllerBase
    {
        private readonly IAdminService _adminService;

        public AdminController(IAdminService adminService)
        {
            _adminService = adminService;
        }

        [HttpGet("users")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetAllUsers()
        {
            var users = await _adminService.GetAllUsersAsync();
            return Ok(users);
        }

        [HttpGet("users/{id}")]
        public async Task<ActionResult<UserDTO>> GetUser(int id)
        {
            var user = await _adminService.GetUserByIdAsync(id);
            if (user == null)
            {
                return NotFound();
            }
            return Ok(user);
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
        }

        [HttpDelete("users/{id}")]
        public async Task<ActionResult> DeleteUser(int id)
        {
            var result = await _adminService.DeleteUserAsync(id);
            if (!result)
            {
                return NotFound();
            }
            return NoContent();
        }

        [HttpGet("objectives")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetAllObjectives()
        {
            var objectives = await _adminService.GetAllObjectivesAsync();
            return Ok(objectives);
        }

        [HttpPost("objectives")]
        public async Task<ActionResult<ObjectiveDTO>> CreateObjective([FromBody] CreateObjectiveDTO createObjectiveDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var adminIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (adminIdClaim == null || !int.TryParse(adminIdClaim.Value, out var adminId))
            {
                return Unauthorized();
            }

            var objective = await _adminService.CreateObjectiveAsync(createObjectiveDto, adminId);
            return CreatedAtAction(nameof(GetAllObjectives), new { id = objective.ObjectiveId }, objective);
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
        }

        [HttpDelete("objectives/{id}")]
        public async Task<ActionResult> DeleteObjective(int id)
        {
            var result = await _adminService.DeleteObjectiveAsync(id);
            if (!result)
            {
                return NotFound();
            }
            return NoContent();
        }

        [HttpGet("reports")]
        public async Task<ActionResult> GenerateReport()
        {
            var reportData = await _adminService.GenerateReportAsync();
            return File(reportData, "text/plain", $"okr-report-{DateTime.UtcNow:yyyy-MM-dd}.txt");
        }
    }
}
