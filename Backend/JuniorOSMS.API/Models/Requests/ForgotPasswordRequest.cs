using System.ComponentModel.DataAnnotations;

namespace JuniorOSMS.API.Models.Requests
{
    public class ForgotPasswordRequestOtp
    {
        [Required]
        public string UserId { get; set; } = string.Empty;
    }

    public class ForgotPasswordVerifyOtp
    {
        [Required]
        public string UserId { get; set; } = string.Empty;

        [Required]
        public string Otp { get; set; } = string.Empty;
    }

    public class ForgotPasswordReset
    {
        [Required]
        public string UserId { get; set; } = string.Empty;

        [Required]
        public string Otp { get; set; } = string.Empty;

        [Required]
        [MinLength(8)]
        public string NewPassword { get; set; } = string.Empty;

        [Required]
        [Compare("NewPassword", ErrorMessage = "Passwords do not match")]
        public string ConfirmPassword { get; set; } = string.Empty;
    }
}