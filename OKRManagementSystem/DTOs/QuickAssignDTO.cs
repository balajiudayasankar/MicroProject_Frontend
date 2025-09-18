// DTOs/QuickAssignDTO.cs - Add to your TeamManagementDTOs.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.DTOs
{
    public class QuickAssignDTO
    {
        [Required]
        public int ManagerId { get; set; }
        
        [Required]
        public int EmployeeId { get; set; }
        
        public string? Notes { get; set; }
    }

    public class TeamStatisticsDTO
    {
        public int TotalManagers { get; set; }
        public int TotalEmployees { get; set; }
        public int AssignedEmployees { get; set; }
        public int UnassignedEmployees { get; set; }
        public double AverageTeamSize { get; set; }
        public int LargestTeamSize { get; set; }
        public int ManagersWithNoTeam { get; set; }
        public int ManagersWithTeams { get; set; }
    }
}
