// DTOs/TeamManagementDTOs.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.DTOs
{
    public class CreateManagerDTO
    {
        [Required]
        public int UserId { get; set; }
        
        public string? Notes { get; set; }
    }

    public class AssignEmployeeToManagerDTO
    {
        [Required]
        public int ManagerId { get; set; }
        
        [Required]
        public List<int> EmployeeIds { get; set; } = new();
        
        public string? Notes { get; set; }
    }

    public class UnassignEmployeeDTO
    {
        [Required]
        public int ManagerTeamId { get; set; }
        
        public string? Reason { get; set; }
    }

    public class ManagerTeamDTO
    {
        public int ManagerTeamId { get; set; }
        public int ManagerId { get; set; }
        public string ManagerName { get; set; } = string.Empty;
        public string ManagerEmail { get; set; } = string.Empty;
        public int EmployeeId { get; set; }
        public string EmployeeName { get; set; } = string.Empty;
        public string EmployeeEmail { get; set; } = string.Empty;
        public DateTime AssignedDate { get; set; }
        public DateTime? UnassignedDate { get; set; }
        public bool IsActive { get; set; }
        public string? Notes { get; set; }
        public string AssignedByAdmin { get; set; } = string.Empty;
    }

    public class ManagerWithTeamDTO
    {
        public int UserId { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string? DepartmentName { get; set; }
        public string? DesignationTitle { get; set; }
        public int TotalEmployees { get; set; }
        public List<EmployeeBasicDTO> TeamMembers { get; set; } = new();
        public DateTime PromotedToManagerDate { get; set; }
    }

    public class EmployeeBasicDTO
    {
        public int UserId { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string? DepartmentName { get; set; }
        public string? DesignationTitle { get; set; }
        public DateTime AssignedDate { get; set; }
        public List<string> ManagerNames { get; set; } = new();
    }

    public class TeamOverviewDTO
    {
        public int TotalManagers { get; set; }
        public int TotalEmployees { get; set; }
        public int UnassignedEmployees { get; set; }
        public List<ManagerWithTeamDTO> Managers { get; set; } = new();
        public List<EmployeeBasicDTO> UnassignedEmployeesList { get; set; } = new();
    }
}
