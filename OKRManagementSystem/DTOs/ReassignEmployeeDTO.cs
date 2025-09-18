// DTOs/ReassignEmployeeDTO.cs - Add this to your TeamManagementDTOs.cs file
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.DTOs
{
    public class ReassignEmployeeDTO
    {
        [Required]
        public int EmployeeId { get; set; }
        
        [Required]
        public int FromManagerId { get; set; }
        
        [Required]
        public int ToManagerId { get; set; }
        
        public string? Notes { get; set; }
    }
}
