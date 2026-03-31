using System.ComponentModel.DataAnnotations;

namespace JuniorOSMS.API.Models.Requests
{
    public class RegisterStudentRequest
    {
        [Required]
        public string FullName { get; set; } = string.Empty;

        [Required]
        public DateTime DateOfBirth { get; set; }

        [Required]
        [RegularExpression("Male|Female|Other")]
        public string Gender { get; set; } = string.Empty;

        [Required]
        public string ClassName { get; set; } = string.Empty;

        public string? Section { get; set; }

        public string? ParentUserId { get; set; }
    }
}