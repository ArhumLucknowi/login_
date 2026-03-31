using JuniorOSMS.API.Helpers;
using JuniorOSMS.API.Models.Requests;
using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Repositories.Interfaces;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class AuthService : IAuthService
    {
        private readonly IAuthRepository _repo;
        private readonly IEmailService _emailService;
        private readonly JwtHelper _jwtHelper;

        public AuthService(IAuthRepository repo, IEmailService emailService, JwtHelper jwtHelper)
        {
            _repo = repo;
            _emailService = emailService;
            _jwtHelper = jwtHelper;
        }

        public async Task<LoginResponse?> LoginAsync(LoginRequest request)
        {
            var user = await _repo.LoginAsync(request.UserId, request.UserType);

            if (user == null || user.IsActive == false)
                return null;

            // ✅ FIX: Removed 3 debug Console.WriteLine statements that were leaking password info to logs
            bool isValid = BCrypt.Net.BCrypt.Verify(request.Password, user.PasswordHash);

            if (!isValid)
                return null;

            var token = _jwtHelper.GenerateToken(
                user.UserId,
                user.UserType,
                user.SchoolId,
                user.FullName
            );

            return new LoginResponse
            {
                Token = token,
                UserId = user.UserId,
                UserType = user.UserType,
                SchoolId = user.SchoolId,
                FullName = user.FullName,
                Email = user.Email,
                Phone = user.Phone
            };
        }

        public async Task<bool> RequestOtpAsync(string userId)
        {
            var user = await _repo.LoginAsync(userId, "Parent")
                       ?? await _repo.LoginAsync(userId, "Teacher")
                       ?? await _repo.LoginAsync(userId, "Admin");

            if (user == null)
                return false;

            string otp = OtpHelper.GenerateOtp();

            await _repo.SaveOtpAsync(userId, otp);

            await _emailService.SendOtpEmailAsync(user.Email ?? "", user.FullName ?? "", otp);

            return true;
        }

        public async Task<bool> VerifyOtpAsync(string userId, string otp)
        {
            return await _repo.VerifyOtpAsync(userId, otp);
        }

        public async Task<bool> ResetPasswordAsync(string userId, string otp, string newPassword)
        {
            bool isValidOtp = await VerifyOtpAsync(userId, otp);
            if (!isValidOtp)
                return false;

            var (hash, salt) = PasswordHelper.HashPassword(newPassword);

            return await _repo.ResetPasswordAsync(userId, otp, hash, salt);
        }

        public async Task<bool> LogoutAsync(string userId)
        {
            return await _repo.LogoutAsync(userId);
        }
    }
}
