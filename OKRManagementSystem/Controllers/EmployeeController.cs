using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;
using System.Security.Claims;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize(Roles = "Employee")]
    public class EmployeeController : ControllerBase
    {
        private readonly IEmployeeService _employeeService;

        public EmployeeController(IEmployeeService employeeService)
        {
            _employeeService = employeeService;
        }

        [HttpGet("keyresults")]
        [Authorize(Roles = "Employee")]
        public async Task<ActionResult<IEnumerable<KeyResultDTO>>> GetAssignedKeyResults()
        {
            try
            {
                var employeeIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (employeeIdClaim == null || !int.TryParse(employeeIdClaim.Value, out var employeeId))
                {
                    return Unauthorized();
                }

                var keyResults = await _employeeService.GetAssignedKeyResultsAsync(employeeId);
                return Ok(keyResults);
            }
            catch (Exception ex)
            {
                // Log the actual error
                Console.WriteLine($"Error in GetAssignedKeyResults: {ex.Message}");
                Console.WriteLine($"Stack trace: {ex.StackTrace}");
                return StatusCode(500, new { message = "Internal server error", details = ex.Message });
            }
        }


        [HttpPost("progress-updates")]
public async Task<ActionResult<ProgressUpdateDTO>> SubmitProgressUpdate([FromBody] CreateProgressUpdateDTO createProgressUpdateDto)
{
    if (!ModelState.IsValid)
    {
        return BadRequest(ModelState);
    }

    try
    {
        var employeeIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
        if (employeeIdClaim == null || !int.TryParse(employeeIdClaim.Value, out var employeeId))
        {
            return Unauthorized();
        }

        var progressUpdate = await _employeeService.SubmitProgressUpdateAsync(createProgressUpdateDto, employeeId);
        return CreatedAtAction(nameof(GetMyProgressUpdates), new { id = progressUpdate.ProgressUpdateId }, progressUpdate);
    }
    catch (Exception ex)
    {
        Console.WriteLine($"Error in SubmitProgressUpdate: {ex.Message}");
        Console.WriteLine($"Stack trace: {ex.StackTrace}");
        return StatusCode(500, new { message = "Failed to submit progress update", details = ex.Message });
    }
}


        [HttpGet("progress-updates")]
        public async Task<ActionResult<IEnumerable<ProgressUpdateDTO>>> GetMyProgressUpdates()
        {
            var employeeIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (employeeIdClaim == null || !int.TryParse(employeeIdClaim.Value, out var employeeId))
            {
                return Unauthorized();
            }

            var progressUpdates = await _employeeService.GetMyProgressUpdatesAsync(employeeId);
            return Ok(progressUpdates);
        }

        [HttpGet("notifications")]
        public async Task<ActionResult<IEnumerable<NotificationDTO>>> GetMyNotifications()
        {
            var employeeIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (employeeIdClaim == null || !int.TryParse(employeeIdClaim.Value, out var employeeId))
            {
                return Unauthorized();
            }

            var notifications = await _employeeService.GetMyNotificationsAsync(employeeId);
            return Ok(notifications);
        }

        [HttpPut("notifications/{id}/read")]
        public async Task<ActionResult> MarkNotificationAsRead(int id)
        {
            var employeeIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (employeeIdClaim == null || !int.TryParse(employeeIdClaim.Value, out var employeeId))
            {
                return Unauthorized();
            }

            var result = await _employeeService.MarkNotificationAsReadAsync(id, employeeId);
            if (!result)
            {
                return NotFound();
            }
            return Ok();
        }
    }
}
