using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;
using System.ComponentModel.DataAnnotations;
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

        // EXISTING METHODS - UNCHANGED
        [HttpGet("objectives")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetAssignedObjectives()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var objectives = await _managerService.GetAssignedObjectivesAsync(managerId);
                return Ok(objectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objectives", details = ex.Message });
            }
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
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to create key results", details = ex.Message });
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
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to update key result", details = ex.Message });
            }
        }

        [HttpDelete("keyresults/{id}")]
        public async Task<ActionResult> DeleteKeyResult(int id)
        {
            try
            {
                var result = await _managerService.DeleteKeyResultAsync(id);
                if (!result)
                {
                    return NotFound();
                }
                return NoContent();
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to delete key result", details = ex.Message });
            }
        }

        [HttpGet("pending-approvals")]
        public async Task<ActionResult<IEnumerable<ProgressUpdateDTO>>> GetPendingApprovals()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var pendingUpdates = await _managerService.GetPendingApprovalsAsync(managerId);
                return Ok(pendingUpdates);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch pending approvals", details = ex.Message });
            }
        }

        [HttpPost("progress-updates/{id}/approve")]
        public async Task<ActionResult<ProgressUpdateDTO>> ApproveProgressUpdate(int id, [FromBody] ApproveProgressUpdateDTO approveDto)
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var result = await _managerService.ApproveProgressUpdateAsync(id, managerId, approveDto.Comments);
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
                return StatusCode(500, new { message = "Failed to approve progress update", details = ex.Message });
            }
        }

        [HttpPost("progress-updates/{id}/reject")]
        public async Task<ActionResult<ProgressUpdateDTO>> RejectProgressUpdate(int id, [FromBody] RejectProgressUpdateDTO rejectDto)
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var result = await _managerService.RejectProgressUpdateAsync(id, managerId, rejectDto.Comments);
                if (result == null)
                {
                    return NotFound();
                }
                return Ok(result);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to reject progress update", details = ex.Message });
            }
        }

        [HttpPost("keyresults/{keyResultId}/comments")]
        public async Task<ActionResult> AddComment(int keyResultId, [FromBody] AddCommentDTO commentDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                if (string.IsNullOrWhiteSpace(commentDto.CommentText))
                {
                    return BadRequest("Comment text is required");
                }

                var result = await _managerService.AddCommentAsync(keyResultId, managerId, commentDto.CommentText);
                if (!result)
                {
                    return NotFound();
                }
                return Ok(new { message = "Comment added successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to add comment", details = ex.Message });
            }
        }

        [HttpGet("team/keyresults")]
        public async Task<ActionResult<IEnumerable<KeyResultDTO>>> GetTeamKeyResults()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var keyResults = await _managerService.GetTeamKeyResultsAsync(managerId);
                return Ok(keyResults);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team key results", details = ex.Message });
            }
        }

        [HttpGet("team/members")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetMyTeam()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var teamMembers = await _managerService.GetMyTeamAsync(managerId);
                return Ok(teamMembers);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch team members", details = ex.Message });
            }
        }

        [HttpGet("available-employees")]
        public async Task<ActionResult<IEnumerable<UserDTO>>> GetAvailableEmployees()
        {
            try
            {
                var availableEmployees = await _managerService.GetAvailableEmployeesAsync();
                return Ok(availableEmployees);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch available employees", details = ex.Message });
            }
        }

        [HttpPost("team/add/{employeeId}")]
        public async Task<ActionResult> AddEmployeeToTeam(int employeeId)
        {
            if (employeeId <= 0)
                return BadRequest(new { message = "Valid employee ID is required." });

            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                await _managerService.AddEmployeeToTeamAsync(managerId, employeeId);
                return Ok(new { message = "Employee added to team successfully" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to add employee to team", details = ex.Message });
            }
        }

        [HttpDelete("team/remove/{employeeId}")]
        public async Task<ActionResult> RemoveEmployeeFromTeam(int employeeId)
        {
            if (employeeId <= 0)
                return BadRequest(new { message = "Valid employee ID is required." });

            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var result = await _managerService.RemoveEmployeeFromTeamAsync(managerId, employeeId);
                if (!result)
                {
                    return NotFound(new { message = "Employee not found in team" });
                }
                return Ok(new { message = "Employee removed from team successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to remove employee from team", details = ex.Message });
            }
        }

        // NEW: OBJECTIVE COMPLETION AND HISTORY ENDPOINTS

        /// <summary>
        /// Get active objectives only (excluding admin-approved completed ones)
        /// </summary>
        [HttpGet("objectives/active")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetActiveObjectives()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var activeObjectives = await _managerService.GetActiveObjectivesAsync(managerId);
                return Ok(activeObjectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch active objectives", details = ex.Message });
            }
        }

        /// <summary>
        /// Submit objective completion for admin approval
        /// </summary>
        [HttpPost("objectives/{objectiveId}/submit-completion")]
        public async Task<ActionResult> SubmitObjectiveCompletion(int objectiveId, [FromBody] SubmitObjectiveCompletionDTO completionDto)
        {
            if (objectiveId <= 0)
                return BadRequest(new { message = "Valid objective ID is required." });

            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var result = await _managerService.SubmitObjectiveCompletionAsync(
                    objectiveId, managerId, completionDto.CompletionNotes);

                if (result)
                {
                    return Ok(new { 
                        message = "Objective completion submitted successfully for admin approval",
                        objectiveId = objectiveId
                    });
                }

                return BadRequest(new { message = "Failed to submit objective completion" });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (UnauthorizedAccessException ex)
            {
                return Forbid(ex.Message);
            }
            catch (InvalidOperationException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to submit objective completion", details = ex.Message });
            }
        }

        /// <summary>
        /// Get completed objectives history
        /// </summary>
        [HttpGet("objectives/history")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetObjectiveHistory()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var completedObjectives = await _managerService.GetObjectiveHistoryAsync(managerId);
                return Ok(completedObjectives);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objective history", details = ex.Message });
            }
        }

        /// <summary>
        /// Get objectives pending admin approval (submitted by this manager)
        /// </summary>
        [HttpGet("objectives/pending-approval")]
        public async Task<ActionResult<IEnumerable<ObjectiveDTO>>> GetObjectivesPendingApproval()
        {
            try
            {
                var managerIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
                if (managerIdClaim == null || !int.TryParse(managerIdClaim.Value, out var managerId))
                {
                    return Unauthorized();
                }

                var activeObjectives = await _managerService.GetActiveObjectivesAsync(managerId);
                var pendingApproval = activeObjectives.Where(o => o.IsManagerCompleted && !o.IsAdminApproved);
                
                return Ok(pendingApproval);
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Failed to fetch objectives pending approval", details = ex.Message });
            }
        }
    }

    // NEW: Additional DTOs for the new endpoints
    public class AddCommentDTO
    {
        public string CommentText { get; set; } = string.Empty;
    }

    

    public class RejectProgressUpdateDTO
    {
        [Required(ErrorMessage = "Comments are required for rejection")]
        public string Comments { get; set; } = string.Empty;
    }
}
