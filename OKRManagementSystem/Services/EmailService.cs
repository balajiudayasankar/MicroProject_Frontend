using System.Net;
using System.Net.Mail;
using OKRManagementSystem.Services.Interfaces;
namespace OKRManagementSystem.Services
{
    public class EmailService : IEmailService
    {
        private readonly IConfiguration _configuration;
        public EmailService(IConfiguration configuration)
        {
            _configuration = configuration;
        }
        // ==========================================
        // EXISTING METHODS (UNCHANGED)
        // ==========================================
        public async Task SendWelcomeEmailAsync(string userEmail, string userName, string temporaryPassword)
        {
            var subject = "Welcome to OKR Management System - Account Created";
            var body = $@"
        <html>
        <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
            <h2>Welcome to OKR Management System</h2>
            <p>Hi {userName},</p>
            <p>Your account has been created. Here are your login details:</p>
            <div style='background-color: #f5f5f5; padding: 10px; margin: 10px 0; border-left: 4px solid #28a745;'>
                Email: {userEmail}<br/>
                Password: <code style='background: #e9ecef; padding: 2px 6px;'>{temporaryPassword}</code>
            </div>
            <p style='background-color: #fff3cd; padding: 10px; border-left: 4px solid #ffeaa7;'>
                This is a temporary password. Please log in and change it as soon as possible.
            </p>
            <p>
                <a href='#' style='background-color: #007bff; color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px;'>
                    Login
                </a>
            </p>
            <p>If you have any questions, contact your admin.</p>
            <p>Thanks,<br/>OKR Team</p>
        </body>
        </html>";
            await SendEmailAsync(userEmail, subject, body, userName);
        }
        public async Task SendEmailAsync(string toEmail, string subject, string body, string? toName = null)
        {
            try
            {
                var emailSettings = _configuration.GetSection("EmailSettings");
                var smtpServer = emailSettings["SmtpServer"];
                var port = int.Parse(emailSettings["Port"]);
                var username = emailSettings["Username"];
                var password = emailSettings["Password"];
                var fromEmail = emailSettings["FromEmail"];
                var fromName = emailSettings["FromName"];
                using var client = new SmtpClient(smtpServer, port)
                {
                    EnableSsl = true,
                    Credentials = new NetworkCredential(username, password)
                };
                var mailMessage = new MailMessage
                {
                    From = new MailAddress(fromEmail, fromName),
                    Subject = subject,
                    Body = body,
                    IsBodyHtml = true
                };
                mailMessage.To.Add(new MailAddress(toEmail, toName ?? toEmail));
                await client.SendMailAsync(mailMessage);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Failed to send email: {ex.Message}");
            }
        }
        public async Task SendObjectiveAssignmentEmailAsync(string managerEmail, string managerName, string objectiveTitle)
        {
            var subject = "New Objective Assigned";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>New Objective Assigned</h2>
                    <p>Hi {managerName},</p>
                    <p>You have a new objective:</p>
                    <div style='background-color: #f5f5f5; padding: 10px; margin: 10px 0; border-left: 4px solid #007bff;'>
                        {objectiveTitle}
                    </div>
                    <p>Please log in to see the details.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(managerEmail, subject, body, managerName);
        }
        public async Task SendKeyResultAssignmentEmailAsync(string employeeEmail, string employeeName, string keyResultTitle, string objectiveTitle)
        {
            var subject = "New Key Result Assigned";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>New Key Result Assigned</h2>
                    <p>Hi {employeeName},</p>
                    <p>You have a new key result:</p>
                    <div style='background-color: #f5f5f5; padding: 10px; margin: 10px 0; border-left: 4px solid #28a745;'>
                        {keyResultTitle}<br/>
                        <small>Under objective: {objectiveTitle}</small>
                    </div>
                    <p>Please log in to start tracking.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(employeeEmail, subject, body, employeeName);
        }
        public async Task SendProgressApprovalEmailAsync(string employeeEmail, string employeeName, string keyResultTitle, bool isApproved, string? comments = null)
        {
            var status = isApproved ? "Approved" : "Rejected";
            var color = isApproved ? "#28a745" : "#dc3545";
            var subject = $"Progress Update {status}";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Progress Update {status}</h2>
                    <p>Hi {employeeName},</p>
                    <p>Your update for <strong>{keyResultTitle}</strong> was <strong style='color: {color}'>{status.ToLower()}</strong>.</p>";
            if (!string.IsNullOrEmpty(comments))
            {
                body += $@"
                    <div style='background:#f5f5f5; padding: 10px; margin: 10px 0; border-left: 4px solid {color};'>
                        <strong>Manager Comments:</strong><br/>
                        {comments}
                    </div>";
            }
            body += @"
                    <p>Please log in to check details.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(employeeEmail, subject, body, employeeName);
        }
        public async Task SendObjectiveApprovalEmailAsync(string managerEmail, string managerName, string objectiveTitle, bool isApproved, string? comments = null)
        {
            var status = isApproved ? "Approved" : "Needs Revision";
            var color = isApproved ? "#28a745" : "#ffc107";
            var subject = $"Objective {status}";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Objective {status}</h2>
                    <p>Hi {managerName},</p>
                    <p>Your objective <strong>{objectiveTitle}</strong> was <strong style='color: {color}'>{status.ToLower()}</strong>.</p>";
            if (!string.IsNullOrEmpty(comments))
            {
                body += $@"
                    <div style='background:#f5f5f5; padding: 10px; margin: 10px 0; border-left: 4px solid {color};'>
                        <strong>Admin Comments:</strong><br/>
                        {comments}
                    </div>";
            }
            body += @"
                    <p>Please check the system for details.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(managerEmail, subject, body, managerName);
        }
        // ==========================================
        // TEAM MANAGEMENT EMAIL METHODS (simple)
        // ==========================================
        public async Task SendPromotionEmailAsync(string userEmail, string userName, string newRole)
        {
            var subject = "Role Promotion - OKR Management System";
            var roleColor = newRole == "Manager" ? "#74f0ed" : "#28a745";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Promotion</h2>
                    <p>Hi {userName},</p>
                    <p>You have been promoted to:</p>
                    <div style='background-color: {roleColor}; color: white; padding: 10px; border-radius: 6px; font-weight: bold; margin: 10px 0; text-align: center;'>
                        {newRole.ToUpper()}
                    </div>";
            if (newRole == "Manager")
            {
                body += $@"
                    <p>You can now:</p>
                    <ul>
                        <li>Lead your team</li>
                        <li>Create and assign objectives</li>
                        <li>Review progress</li>
                        <li>Plan strategically</li>
                    </ul>";
            }
            else
            {
                body += $@"
                    <p>You can now:</p>
                    <ul>
                        <li>Access extra features</li>
                        <li>Set goals actively</li>
                        <li>Work well with your team</li>
                    </ul>";
            }
            body += $@"
                    <p>Log in to see your new role.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(userEmail, subject, body, userName);
        }
        public async Task SendRoleChangeEmailAsync(string userEmail, string userName, string newRole, string? reason = null)
        {
            var subject = "Role Update";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Role Update</h2>
                    <p>Hi {userName},</p>
                    <p>Your role changed to:</p>
                    <div style='background-color: #74f0ed; color: #000; padding: 10px; border-radius: 15px; font-weight: bold; margin: 10px 0; width: fit-content;'>
                        {newRole.ToUpper()}
                    </div>";
            if (!string.IsNullOrEmpty(reason))
            {
                body += $@"
                    <div style='background-color: #fff3cd; padding: 10px; border-radius: 5px; margin: 15px 0; color: #856404;'>
                        Reason: {reason}
                    </div>";
            }
            body += $@"
                    <p>Please log in to check your new role.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(userEmail, subject, body, userName);
        }
        public async Task SendTeamAssignmentEmailAsync(string employeeEmail, string employeeName, string managerName)
        {
            var subject = "Team Assignment";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Team Assignment</h2>
                    <p>Hi {employeeName},</p>
                    <p>You have been added to a team managed by:</p>
                    <div style='background-color: #d0e7ff; padding: 10px; border-radius: 6px; font-weight: bold; margin: 10px 0; color: #007bff;'>
                        {managerName}
                    </div>
                    <p>This means you will:</p>
                    <ul>
                        <li>Report directly to your manager</li>
                        <li>Work on team goals</li>
                        <li>Have regular feedback</li>
                        <li>Collaborate with the team</li>
                    </ul>
                    <p>Please check your dashboard for details.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(employeeEmail, subject, body, employeeName);
        }
        public async Task SendTeamUnassignmentEmailAsync(string employeeEmail, string employeeName, string managerName, string? reason = null)
        {
            var subject = "Team Assignment Update";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Team Assignment Update</h2>
                    <p>Hi {employeeName},</p>
                    <p>Your assignment under {managerName} has changed.</p>";
            if (!string.IsNullOrEmpty(reason))
            {
                body += $@"
                    <div style='background-color: #fff3cd; padding: 10px; border-radius: 5px; margin: 10px 0; color: #856404;'>
                        Reason: {reason}
                    </div>";
            }
            body += $@"
                    <p>You might be assigned to a new team soon. Please continue your work and check your dashboard.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(employeeEmail, subject, body, employeeName);
        }
        public async Task SendTeamReassignmentEmailAsync(string employeeEmail, string employeeName, string newManagerName)
        {
            var subject = "Team Reassignment";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Team Reassignment</h2>
                    <p>Hi {employeeName},</p>
                    <p>You have a new manager:</p>
                    <div style='background-color: #d4edda; color: #155724; padding: 10px; border-radius: 6px; font-weight: bold; margin: 10px 0; width: fit-content;'>
                        {newManagerName}
                    </div>
                    <p>Next steps:</p>
                    <ul>
                        <li>Set up an intro meeting</li>
                        <li>Review goals</li>
                        <li>Meet the team</li>
                        <li>Understand processes</li>
                        <li>Know who to ask for help</li>
                    </ul>
                    <p>Your previous work has been handed over.</p>
                    <p>Good luck with your new team!</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(employeeEmail, subject, body, employeeName);
        }
        public async Task SendManagerNotificationEmailAsync(string managerEmail, string managerName, string employeeName, string action)
        {
            var subject = $"Team Update - {action}";
            var actionColor = action.ToLower().Contains("assigned") ? "#28a745" : action.ToLower().Contains("removed") ? "#dc3545" : "#ffc107";
            var body = $@"
                <html>
                <body style='font-family: Arial, sans-serif; max-width: 600px; margin: auto;'>
                    <h2>Team Update</h2>
                    <div style='background-color: #f8f9fa; border-left: 4px solid {actionColor}; padding: 15px; border-radius: 5px; margin: 15px 0;'>
                        <p>Hi {managerName},</p>
                        <p>{employeeName} was {action.ToLower()} your team.</p>
                    </div>
                    <p>Please update your team plans as needed.</p>
                    <p>Thanks,<br/>OKR Team</p>
                </body>
                </html>";
            await SendEmailAsync(managerEmail, subject, body, managerName);
        }
    }
}
