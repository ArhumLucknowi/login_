using System.Threading.Tasks;

namespace JuniorOSMS.API.Repositories.Interfaces
{
    public interface IAuthRepository
    {
        Task<dynamic?> LoginAsync(string userId, string userType);

        Task<bool> SaveOtpAsync(string userId, string otp);

        Task<bool> VerifyOtpAsync(string userId, string otp);

        Task<bool> ResetPasswordAsync(string userId, string otp, string newHash, string newSalt);

        Task<bool> LogoutAsync(string userId);
    }
}