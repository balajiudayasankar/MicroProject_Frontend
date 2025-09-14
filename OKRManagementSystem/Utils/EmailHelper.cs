namespace OKRManagementSystem.Utils
{
    public static class EmailHelper
    {
        public static async Task SendEmailAsync(string toEmail, string subject, string message, IConfiguration configuration)
        {
            try
            {
                Console.WriteLine($"Email would be sent to: {toEmail}");
                Console.WriteLine($"Subject: {subject}");
                Console.WriteLine($"Message: {message}");
                
                await Task.Delay(100);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error sending email: {ex.Message}");
            }
        }

        public static string GenerateObjectiveAssignmentEmail(string managerName, string objectiveTitle)
        {
            return $@"
                <h2>New Objective Assigned</h2>
                <p>Hello {managerName},</p>
                <p>You have been assigned a new objective: <strong>{objectiveTitle}</strong></p>
                <p>Please log in to the OKR Management System to view details and create key results.</p>
                <p>Best regards,<br/>OKR Management Team</p>
            ";
        }

        public static string GenerateKeyResultAssignmentEmail(string employeeName, string keyResultTitle, string objectiveTitle)
        {
            return $@"
                <h2>New Key Result Assigned</h2>
                <p>Hello {employeeName},</p>
                <p>You have been assigned a new key result: <strong>{keyResultTitle}</strong></p>
                <p>This is part of the objective: <strong>{objectiveTitle}</strong></p>
                <p>Please log in to the OKR Management System to start tracking your progress.</p>
                <p>Best regards,<br/>OKR Management Team</p>
            ";
        }

        public static string GenerateProgressUpdateNotificationEmail(string managerName, string employeeName, string keyResultTitle)
        {
            return $@"
                <h2>Progress Update Submitted</h2>
                <p>Hello {managerName},</p>
                <p>{employeeName} has submitted a progress update for: <strong>{keyResultTitle}</strong></p>
                <p>Please log in to review and approve or provide feedback.</p>
                <p>Best regards,<br/>OKR Management Team</p>
            ";
        }

        public static string GenerateApprovalNotificationEmail(string employeeName, string keyResultTitle, bool isApproved, string? comments = null)
        {
            var status = isApproved ? "approved" : "rejected";
            var commentSection = !string.IsNullOrEmpty(comments) ? $"<p><strong>Comments:</strong> {comments}</p>" : "";
            
            return $@"
                <h2>Progress Update {char.ToUpper(status[0])}{status.Substring(1)}</h2>
                <p>Hello {employeeName},</p>
                <p>Your progress update for <strong>{keyResultTitle}</strong> has been {status}.</p>
                {commentSection}
                <p>Please log in to the OKR Management System to view details.</p>
                <p>Best regards,<br/>OKR Management Team</p>
            ";
        }
    }
}
