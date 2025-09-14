using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;
using System.Security.Claims;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize(Roles = "Manager")]
    public class ManagerController : ControllerBase
    {
        private readonly IManagerService _managerService;

        public ManagerController(IManagerService managerService)
        {
            _managerService = managerService;
        }

        [HttpGet("objectives")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetAssignedObjectives()
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            var objectives = await _managerService.GetAssignedObjectivesAsync(managerId);
            return Ok(objectives);
        }

        [HttpPost("objectives/{objectiveId}/keyresults")]
        public async Task<ActionResult<IEnumerable<KeyResultDTO>>> CreateKeyResults(int objectiveId, [FromBody] List<CreateKeyResultDTO> createKeyResultDtos)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var keyResults = await _managerService.CreateKeyResultsAsync(objectiveId, createKeyResultDtos);
                return Ok(keyResults);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPut("keyresults/{id}")]
        public async Task<ActionResult<KeyResultDTO>> UpdateKeyResult(int id, [FromBody] UpdateKeyResultDTO updateKeyResultDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var keyResult = await _managerService.UpdateKeyResultAsync(id, updateKeyResultDto);
                if (keyResult == null)
                {
                    return NotFound();
                }
                return Ok(keyResult);
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpDelete("keyresults/{id}")]
        public async Task<ActionResult> DeleteKeyResult(int id)
        {
            var result = await _managerService.DeleteKeyResultAsync(id);
            if (!result)
            {
                return NotFound();
            }
            return NoContent();
        }

        [HttpGet("pending-approvals")]
        public async Task<ActionResult<IEnumerable<ProgressUpdateDTO>>> GetPendingApprovals()
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            var pendingUpdates = await _managerService.GetPendingApprovalsAsync(managerId);
            return Ok(pendingUpdates);
        }

        [HttpPost("progress-updates/{id}/approve")]
        public async Task<ActionResult<ProgressUpdateDTO>> ApproveProgressUpdate(int id, [FromBody] string? comments = null)
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            try
            {
                var result = await _managerService.ApproveProgressUpdateAsync(id, managerId, comments);
                if (result == null)
                {
                    return NotFound();
                }
                return Ok(result);
            }
            catch (InvalidOperationException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "An error occurred while approving the progress update" });
            }
        }


        [HttpPost("progress-updates/{id}/reject")]
        public async Task<ActionResult<ProgressUpdateDTO>> RejectProgressUpdate(int id, [FromBody] string? comments = null)
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            var result = await _managerService.RejectProgressUpdateAsync(id, managerId, comments);
            if (result == null)
            {
                return NotFound();
            }
            return Ok(result);
        }

        [HttpPost("keyresults/{keyResultId}/comments")]
        public async Task<ActionResult> AddComment(int keyResultId, [FromBody] string commentText)
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            if (string.IsNullOrWhiteSpace(commentText))
            {
                return BadRequest("Comment text is required");
            }

            var result = await _managerService.AddCommentAsync(keyResultId, managerId, commentText);
            if (!result)
            {
                return NotFound();
            }
            return Ok();
        }

        [HttpGet("team/keyresults")]
        public async Task<ActionResult<IEnumerable<KeyResultDTO>>> GetTeamKeyResults()
        {
            var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
            {
                return Unauthorized();
            }

            var keyResults = await _managerService.GetTeamKeyResultsAsync(managerId);
            return Ok(keyResults);
        }
        // Add these methods to your existing ManagerController.cs

[HttpGet("team/members")]
public async Task<ActionResult<IEnumerable<UserDTO>>> GetMyTeam()
{
    var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
    if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
    {
        return Unauthorized();
    }

    var teamMembers = await _managerService.GetMyTeamAsync(managerId);
    return Ok(teamMembers);
}

[HttpGet("available-employees")]
public async Task<ActionResult<IEnumerable<UserDTO>>> GetAvailableEmployees()
{
    var availableEmployees = await _managerService.GetAvailableEmployeesAsync();
    return Ok(availableEmployees);
}

[HttpPost("team/add/{employeeId}")]
public async Task<ActionResult> AddEmployeeToTeam(int employeeId)
{
    var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
    if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
    {
        return Unauthorized();
    }

    try
    {
        await _managerService.AddEmployeeToTeamAsync(managerId, employeeId);
        return Ok();
    }
    catch (ArgumentException ex)
    {
        return BadRequest(new { message = ex.Message });
    }
}

[HttpDelete("team/remove/{employeeId}")]
public async Task<ActionResult> RemoveEmployeeFromTeam(int employeeId)
{
    var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
    if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
    {
        return Unauthorized();
    }

    var result = await _managerService.RemoveEmployeeFromTeamAsync(managerId, employeeId);
    if (!result)
    {
        return NotFound();
    }
    return Ok();
}

    }
}
