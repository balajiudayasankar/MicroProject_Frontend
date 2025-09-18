namespace OKRManagementSystem.Services.Interfaces
{
    public interface IEmailService
    {
        // Existing methods (unchanged)
        Task SendEmailAsync(string toEmail, string subject, string body, string? toName = null);
        Task SendObjectiveAssignmentEmailAsync(string managerEmail, string managerName, string objectiveTitle);
        Task SendKeyResultAssignmentEmailAsync(string employeeEmail, string employeeName, string keyResultTitle, string objectiveTitle);
        Task SendWelcomeEmailAsync(string userEmail, string userName, string temporaryPassword);
        Task SendProgressApprovalEmailAsync(string employeeEmail, string employeeName, string keyResultTitle, bool isApproved, string? comments = null);
        Task SendObjectiveApprovalEmailAsync(string managerEmail, string managerName, string objectiveTitle, bool isApproved, string? comments = null);
        
        // NEW: Team Management Email Methods
        Task SendPromotionEmailAsync(string userEmail, string userName, string newRole);
        Task SendRoleChangeEmailAsync(string userEmail, string userName, string newRole, string? reason = null);
        Task SendTeamAssignmentEmailAsync(string employeeEmail, string employeeName, string managerName);
        Task SendTeamUnassignmentEmailAsync(string employeeEmail, string employeeName, string managerName, string? reason = null);
        Task SendTeamReassignmentEmailAsync(string employeeEmail, string employeeName, string newManagerName);
        Task SendManagerNotificationEmailAsync(string managerEmail, string managerName, string employeeName, string action);
    }
}
