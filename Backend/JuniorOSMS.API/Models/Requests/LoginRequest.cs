using System.ComponentModel.DataAnnotations;

namespace JuniorOSMS.API.Models.Requests
{
    public class LoginRequest
    {
        [Required]
        public string UserId { get; set; } = string.Empty;

        [Required]
        public string Password { get; set; } = string.Empty;

        [Required]
        [RegularExpression("Admin|Teacher|Parent", ErrorMessage = "Invalid UserType")]
        public string UserType { get; set; } = string.Empty;
    }
}