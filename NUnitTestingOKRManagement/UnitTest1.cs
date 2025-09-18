using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Claims;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Moq;
using NUnit.Framework;
using OKRManagementSystem.Controllers;
using OKRManagementSystem.DTOs;
using OKRManagementSystem.Models;
using OKRManagementSystem.Services.Interfaces;
using OKRManagementSystem.Data;
using Microsoft.EntityFrameworkCore;
using System.Text;
using Microsoft.EntityFrameworkCore;

namespace OKRManagementSystem.Tests
{
    [TestFixture]
    public class ControllerTests
    {
        private Mock<IAdminService> adminServiceMock;
        private Mock<ITeamManagementService> teamServiceMock;
        private Mock<IAuthService> authServiceMock;
        private Mock<IOtpService> otpServiceMock;
        private ApplicationDbContext context;
        private AdminController adminController;
        private AuthController authController;
        private ClaimsPrincipal adminPrincipal;

        [SetUp]
        public void Setup()
        {
            adminServiceMock = new Mock<IAdminService>();
            teamServiceMock = new Mock<ITeamManagementService>();
            authServiceMock = new Mock<IAuthService>();
            otpServiceMock = new Mock<IOtpService>();

            var options = new DbContextOptionsBuilder<ApplicationDbContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;
            context = new ApplicationDbContext(options);

            adminController = new AdminController(adminServiceMock.Object, context);
            authController = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            adminPrincipal = new ClaimsPrincipal(new ClaimsIdentity(new Claim[]
            {
                new Claim(ClaimTypes.NameIdentifier, "1"),
                new Claim(ClaimTypes.Role, "Admin")
            }, "mock"));

            var serviceProviderMock = new Mock<IServiceProvider>();
            serviceProviderMock.Setup(x => x.GetService(typeof(ITeamManagementService))).Returns(teamServiceMock.Object);

            adminController.ControllerContext = new ControllerContext()
            {
                HttpContext = new DefaultHttpContext()
                {
                    User = adminPrincipal,
                    RequestServices = serviceProviderMock.Object
                }
            };

            authController.ControllerContext = new ControllerContext()
            {
                HttpContext = new DefaultHttpContext()
                {
                    User = adminPrincipal,
                    RequestServices = serviceProviderMock.Object
                }
            };
        }

        [TearDown]
        public void TearDown()
        {
            context?.Dispose();
        }

        [Test]
        public async Task GetAllUsers_ReturnsOk()
        {
            var users = new List<UserDTO> { new UserDTO { UserId = 1, FullName = "User1" } };
            adminServiceMock.Setup(x => x.GetAllUsersAsync()).ReturnsAsync(users);

            var result = await adminController.GetAllUsers();

            Assert.That(result.Result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task GetAllUsers_ThrowsException_ReturnsInternalServerError()
        {
            adminServiceMock.Setup(x => x.GetAllUsersAsync()).ThrowsAsync(new Exception("fail"));

            var result = await adminController.GetAllUsers();

            Assert.That(result.Result, Is.InstanceOf<ObjectResult>());
            var objResult = result.Result as ObjectResult;
            Assert.That(objResult.StatusCode, Is.EqualTo(500));
        }

        [Test]
        public async Task GetUsersByRole_ValidRole_ReturnsOk()
        {
            var userList = new List<User>
            {
                new User { UserId = 1, Role = Role.Manager, IsActive = true },
                new User { UserId = 2, Role = Role.Employee, IsActive = true }
            };
            await context.Users.AddRangeAsync(userList);
            await context.SaveChangesAsync();

            var result = await adminController.GetUsersByRole("Manager");

            Assert.That(result.Result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task GetUsersByRole_InvalidRole_ReturnsBadRequest()
        {
            var result = await adminController.GetUsersByRole("Invalid");

            Assert.That(result.Result, Is.InstanceOf<BadRequestObjectResult>());
        }

        [Test]
        public async Task GetUser_ValidId_ReturnsOk()
        {
            var user = new UserDTO { UserId = 1, FullName = "User1" };
            adminServiceMock.Setup(x => x.GetUserByIdAsync(1)).ReturnsAsync(user);

            var result = await adminController.GetUser(1);

            Assert.That(result.Result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task GetUser_NotFound_ReturnsNotFound()
        {
            adminServiceMock.Setup(x => x.GetUserByIdAsync(99)).ReturnsAsync((UserDTO)null);

            var result = await adminController.GetUser(99);

            Assert.That(result.Result, Is.InstanceOf<NotFoundResult>());
        }

        [Test]
        public async Task CreateUser_ValidUser_ReturnsCreated()
        {
            var createDto = new CreateUserDTO { Email = "test@test.com", FullName = "Test User" };
            var user = new UserDTO { UserId = 1, Email = "test@test.com", FullName = "Test User" };

            adminServiceMock.Setup(x => x.CreateUserAsync(createDto)).ReturnsAsync(user);

            var result = await adminController.CreateUser(createDto);

            Assert.That(result.Result, Is.InstanceOf<CreatedAtActionResult>());
        }

        [Test]
        public async Task CreateUser_InvalidModel_ReturnsBadRequest()
        {
            adminController.ModelState.AddModelError("Email", "Required");
            var createDto = new CreateUserDTO();

            var result = await adminController.CreateUser(createDto);

            Assert.That(result.Result, Is.InstanceOf<BadRequestObjectResult>());
        }

        [Test]
        public async Task CreateUser_DuplicateEmail_ReturnsBadRequest()
        {
            var createDto = new CreateUserDTO { Email = "duplicate@test.com" };
            adminServiceMock.Setup(x => x.CreateUserAsync(createDto)).ThrowsAsync(new ArgumentException("duplicate"));

            var result = await adminController.CreateUser(createDto);

            Assert.That(result.Result, Is.InstanceOf<BadRequestObjectResult>());
        }

        [Test]
        public async Task UpdateUser_Valid_ReturnsOk()
        {
            var updateDto = new UpdateUserDTO { FullName = "Updated" };
            var user = new UserDTO { UserId = 1, FullName = "Updated" };

            adminServiceMock.Setup(x => x.UpdateUserAsync(1, updateDto)).ReturnsAsync(user);

            var result = await adminController.UpdateUser(1, updateDto);

            Assert.That(result.Result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task UpdateUser_NotFound_ReturnsNotFound()
        {
            var updateDto = new UpdateUserDTO { FullName = "Updated" };
            adminServiceMock.Setup(x => x.UpdateUserAsync(99, updateDto)).ReturnsAsync((UserDTO)null);

            var result = await adminController.UpdateUser(99, updateDto);

            Assert.That(result.Result, Is.InstanceOf<NotFoundResult>());
        }

        [Test]
        public async Task DeleteUser_Success_ReturnsNoContent()
        {
            adminServiceMock.Setup(x => x.DeleteUserAsync(1)).ReturnsAsync(true);

            var result = await adminController.DeleteUser(1);

            Assert.That(result, Is.InstanceOf<NoContentResult>());
        }

        [Test]
        public async Task DeleteUser_NotFound_ReturnsNotFound()
        {
            adminServiceMock.Setup(x => x.DeleteUserAsync(99)).ReturnsAsync(false);

            var result = await adminController.DeleteUser(99);

            Assert.That(result, Is.InstanceOf<NotFoundResult>());
        }
        [Test]
        public async Task Login_ValidCredentials_ReturnsOk()
        {
            var loginDto = new LoginDTO { Email = "user@test.com", Password = "password" };
            var loginResponse = new LoginResponseDTO
            {
                Token = "token",
                User = new UserDTO { Email = "user@test.com", FullName = "User" }
            };
            authServiceMock.Setup(a => a.LoginAsync(loginDto)).ReturnsAsync(loginResponse);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.Login(loginDto);

            Assert.That(result.Result, Is.InstanceOf<OkObjectResult>());
        }

        // [Test]
        // public async Task Login_InvalidCredentials_ReturnsUnauthorized()
        // {
        //     var loginDto = new LoginDTO { Email = "user@test.com", Password = "wrong" };
        //     authServiceMock.Setup(a => a.LoginAsync(loginDto)).ReturnsAsync((LoginResponseDTO)null);

        //     var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

        //     var result = await controller.Login(loginDto);

        //     Assert.That(result.Result, Is.InstanceOf<UnauthorizedResult>());
        // }

        [Test]
        public async Task Register_ValidUser_ReturnsCreated()
        {
            var createDto = new CreateUserDTO { Email = "new@test.com", FullName = "New User" };
            var user = new UserDTO { UserId = 1, Email = "new@test.com", FullName = "New User" };
            authServiceMock.Setup(a => a.RegisterAsync(createDto)).ReturnsAsync(user);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.Register(createDto);

            Assert.That(result.Result, Is.InstanceOf<CreatedAtActionResult>());
        }

        [Test]
        public async Task Register_ExistingUser_ReturnsBadRequest()
        {
            var createDto = new CreateUserDTO { Email = "existing@test.com" };
            authServiceMock.Setup(a => a.RegisterAsync(createDto)).ReturnsAsync((UserDTO)null);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.Register(createDto);

            Assert.That(result.Result, Is.InstanceOf<BadRequestObjectResult>());
        }

        [Test]
        public async Task ForgotPassword_ValidEmail_ReturnsOk()
        {
            var forgotDto = new ForgotPasswordDTO { Email = "user@test.com" };
            await context.Users.AddAsync(new User { Email = "user@test.com" });
            await context.SaveChangesAsync();

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.ForgotPassword(forgotDto);

            Assert.That(result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task ForgotPassword_InvalidEmail_ReturnsOk()
        {
            var forgotDto = new ForgotPasswordDTO { Email = "no@one.com" };

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.ForgotPassword(forgotDto);

            Assert.That(result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task VerifyOtp_Valid_ReturnsOk()
        {
            var verifyDto = new VerifyOtpDTO { Email = "user@test.com", OtpCode = "123456" };
            otpServiceMock.Setup(o => o.VerifyOtpAsync(verifyDto.Email, verifyDto.OtpCode, OtpType.PasswordReset)).ReturnsAsync(true);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.VerifyOtp(verifyDto);

            Assert.That(result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task ResetPassword_Valid_ReturnsOk()
        {
            var resetDto = new ResetPasswordDTO { Email = "user@test.com", OtpCode = "123456", NewPassword = "NewPass123" };
            otpServiceMock.Setup(o => o.ResetPasswordWithOtpAsync(resetDto.Email, resetDto.OtpCode, resetDto.NewPassword)).ReturnsAsync(true);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.ResetPassword(resetDto);

            Assert.That(result, Is.InstanceOf<OkObjectResult>());
        }

        [Test]
        public async Task ResetPassword_Invalid_ReturnsBadRequest()
        {
            var resetDto = new ResetPasswordDTO { Email = "user@test.com", OtpCode = "wrong", NewPassword = "NewPass123" };
            otpServiceMock.Setup(o => o.ResetPasswordWithOtpAsync(resetDto.Email, resetDto.OtpCode, resetDto.NewPassword)).ReturnsAsync(false);

            var controller = new AuthController(authServiceMock.Object, otpServiceMock.Object, context);

            var result = await controller.ResetPassword(resetDto);

            Assert.That(result, Is.InstanceOf<BadRequestObjectResult>());
        }
        
    }
}
        