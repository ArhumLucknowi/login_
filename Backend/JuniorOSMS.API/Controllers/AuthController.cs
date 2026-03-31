using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using JuniorOSMS.API.Models.Requests;
using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Controllers
{
    [ApiController]
    [Route("api/auth")]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _service;

        public AuthController(IAuthService service)
        {
            _service = service;
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login(LoginRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var result = await _service.LoginAsync(request);

            if (result == null)
                return Unauthorized(new ApiResponse<object> { Success = false, Message = "Invalid credentials" });

            return Ok(new ApiResponse<LoginResponse>
            {
                Success = true,
                Message = "Login successful",
                Data = result
            });
        }

        [HttpPost("forgot/request-otp")]
        public async Task<IActionResult> RequestOtp(ForgotPasswordRequestOtp request)
        {
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var success = await _service.RequestOtpAsync(request.UserId);

            if (!success)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "User not found" });

            return Ok(new ApiResponse<object> { Success = true, Message = "OTP sent successfully" });
        }

        [HttpPost("forgot/verify-otp")]
        public async Task<IActionResult> VerifyOtp(ForgotPasswordVerifyOtp request)
        {
            var success = await _service.VerifyOtpAsync(request.UserId, request.Otp);

            return Ok(new ApiResponse<object>
            {
                Success = success,
                Message = success ? "OTP verified" : "Invalid OTP"
            });
        }

        [HttpPost("forgot/reset")]
        public async Task<IActionResult> ResetPassword(ForgotPasswordReset request)
        {
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var success = await _service.ResetPasswordAsync(request.UserId, request.Otp, request.NewPassword);

            return Ok(new ApiResponse<object>
            {
                Success = success,
                Message = success ? "Password reset successful" : "Failed to reset password"
            });
        }

        [Authorize]
        [HttpPost("logout")]
        public async Task<IActionResult> Logout()
        {
            var userId = User.FindFirst("UserId")?.Value;

            await _service.LogoutAsync(userId!);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "Logged out successfully"
            });
        }
    }
}