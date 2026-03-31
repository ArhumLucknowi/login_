using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using JuniorOSMS.API.Services.Interfaces;
using JuniorOSMS.API.Models.Responses;

namespace JuniorOSMS.API.Controllers
{
    [ApiController]
    [Route("")]
    public class BirthdayController : ControllerBase
    {
        private readonly IBirthdayService _service;

        public BirthdayController(IBirthdayService service)
        {
            _service = service;
        }

        [Authorize]
        [HttpGet("api/teacher/birthdays/today")]
        public async Task<IActionResult> GetToday()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Teacher") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetTodayAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/teacher/birthdays/upcoming")]
        public async Task<IActionResult> GetUpcoming()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Teacher") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetUpcomingAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/teacher/birthdays/in3days")]
        public async Task<IActionResult> GetIn3Days()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Teacher") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetIn3DaysAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/teacher/birthdays/summary")]
        public async Task<IActionResult> GetSummary()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Teacher") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetSummaryAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/parent/birthdays/child")]
        public async Task<IActionResult> GetChildBirthday()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Parent") return Forbid();

            var parentId = User.FindFirst("UserId")!.Value;
            var result = await _service.CheckChildAsync(parentId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/parent/birthdays/today")]
        public async Task<IActionResult> GetParentToday()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Parent") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetTodayAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }

        [Authorize]
        [HttpGet("api/parent/birthdays/upcoming")]
        public async Task<IActionResult> GetParentUpcoming()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Parent") return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var result = await _service.GetUpcomingAsync(schoolId);
            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }
    }
}