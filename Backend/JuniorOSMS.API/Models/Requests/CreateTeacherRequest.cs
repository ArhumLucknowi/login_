using System.ComponentModel.DataAnnotations;

namespace JuniorOSMS.API.Models.Requests
{
    public class CreateTeacherRequest
    {
        [Required]
        public string FullName { get; set; } = string.Empty;

        [Required, EmailAddress]
        public string Email { get; set; } = string.Empty;

        [Required]
        public string Phone { get; set; } = string.Empty;

        [Required, MinLength(8)]
        public string Password { get; set; } = string.Empty;

        [Required]
        public string ClassName { get; set; } = string.Empty;

        public string? Section { get; set; }
    }
}