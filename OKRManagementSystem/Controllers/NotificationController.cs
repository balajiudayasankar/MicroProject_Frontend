using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize]
    public class NotificationController : ControllerBase
    {
        private readonly INotificationService _notificationService;

        public NotificationController(INotificationService notificationService)
        {
            _notificationService = notificationService;
        }

        [HttpPost]
        [Authorize(Roles = "Admin,Manager")]
        public async Task<ActionResult> SendNotification([FromBody] CreateNotificationDTO createNotificationDto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            await _notificationService.SendNotificationAsync(createNotificationDto);
            return Ok();
        }

        [HttpPost("check-overdue")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult> CheckOverdueTasks()
        {
            await _notificationService.NotifyOverdueTasksAsync();
            return Ok(new { message = "Overdue task notifications sent" });
        }
    }
}
