using System.Collections.Generic;
using System.Security.Claims;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Moq;
using NUnit.Framework;
using OKRManagementSystem.Controllers;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Services.Interfaces;

namespace OKRManagementSystem.Tests
{
    [TestFixture]
    public class SimpleManagerControllerTests
    {
        private Mock<IManagerService> managerServiceMock;
        private ManagerController controller;

        [SetUp]
        public void Setup()
        {
            managerServiceMock = new Mock<IManagerService>();
            controller = new ManagerController(managerServiceMock.Object);

            var user = new ClaimsPrincipal(new ClaimsIdentity(new Claim[]
            {
                new Claim(ClaimTypes.NameIdentifier, "1"),
                new Claim(ClaimTypes.Role, "Manager")
            }, "mock"));

            controller.ControllerContext = new ControllerContext
            {
                HttpContext = new DefaultHttpContext { User = user }
            };
        }

        [Test]
        public async Task GetAssignedObjectives_ReturnsOk()
        {
            managerServiceMock.Setup(s => s.GetAssignedObjectivesAsync(1))
                .ReturnsAsync(new List<ObjectiveDTO> { new ObjectiveDTO { ObjectiveId = 1, Title = "Test Objective" } });

            var result = await controller.GetAssignedObjectives();

            Assert.That(result.Result, Is.TypeOf<OkObjectResult>());
        }

        // [Test]
        // public async Task GetAssignedObjectives_NoUserId_ReturnsUnauthorized()
        // {
        //     controller.ControllerContext.HttpContext.User = new ClaimsPrincipal(new ClaimsIdentity());

        //     var result = await controller.GetAssignedObjectives();

        //     Assert.That(result, Is.TypeOf<UnauthorizedResult>());
        // }

        [Test]
        public async Task CreateKeyResults_ValidInput_ReturnsOk()
        {
            var input = new List<CreateKeyResultDTO> { new CreateKeyResultDTO { Title = "KR1" } };
            managerServiceMock.Setup(s => s.CreateKeyResultsAsync(1, input))
                .ReturnsAsync(new List<KeyResultDTO> { new KeyResultDTO { Title = "KR1" } });

            var result = await controller.CreateKeyResults(1, input);

            Assert.That(result.Result, Is.TypeOf<OkObjectResult>());
        }

        [Test]
        public async Task CreateKeyResults_InvalidModel_ReturnsBadRequest()
        {
            controller.ModelState.AddModelError("Error", "Invalid");
            var result = await controller.CreateKeyResults(1, new List<CreateKeyResultDTO>());

            Assert.That(result.Result, Is.TypeOf<BadRequestObjectResult>());
        }

        [Test]
        public async Task UpdateKeyResult_ReturnsOk()
        {
            var dto = new UpdateKeyResultDTO { Title = "Updated" };
            managerServiceMock.Setup(s => s.UpdateKeyResultAsync(1, dto))
                .ReturnsAsync(new KeyResultDTO { Title = "Updated" });

            var result = await controller.UpdateKeyResult(1, dto);

            Assert.That(result.Result, Is.TypeOf<OkObjectResult>());
        }

        [Test]
        public async Task UpdateKeyResult_NotFound_ReturnsNotFound()
        {
            var dto = new UpdateKeyResultDTO { Title = "Updated" };
            managerServiceMock.Setup(s => s.UpdateKeyResultAsync(999, dto))
                .ReturnsAsync((KeyResultDTO)null);

            var result = await controller.UpdateKeyResult(999, dto);

            Assert.That(result.Result, Is.TypeOf<NotFoundResult>());
        }

        [Test]
        public async Task DeleteKeyResult_ReturnsNoContent()
        {
            managerServiceMock.Setup(s => s.DeleteKeyResultAsync(1)).ReturnsAsync(true);

            var result = await controller.DeleteKeyResult(1);

            Assert.That(result, Is.TypeOf<NoContentResult>());
        }

        [Test]
        public async Task DeleteKeyResult_NotFound_ReturnsNotFound()
        {
            managerServiceMock.Setup(s => s.DeleteKeyResultAsync(999)).ReturnsAsync(false);

            var result = await controller.DeleteKeyResult(999);

            Assert.That(result, Is.TypeOf<NotFoundResult>());
        }

        
    }
}
