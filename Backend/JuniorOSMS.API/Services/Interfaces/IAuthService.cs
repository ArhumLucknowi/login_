using JuniorOSMS.API.Models.Requests;
using JuniorOSMS.API.Models.Responses;

namespace JuniorOSMS.API.Services.Interfaces
{
    public interface IAuthService
    {
        Task<LoginResponse?> LoginAsync(LoginRequest request);
        Task<bool> RequestOtpAsync(string userId);
        Task<bool> VerifyOtpAsync(string userId, string otp);
        Task<bool> ResetPasswordAsync(string userId, string otp, string newPassword);
        Task<bool> LogoutAsync(string userId);
    }
}