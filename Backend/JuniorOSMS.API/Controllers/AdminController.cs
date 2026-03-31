using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using JuniorOSMS.API.Models.Requests;
using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Controllers
{
    [ApiController]
    [Route("api/admin")]
    [Authorize]
    public class AdminController : ControllerBase
    {
        private readonly IAdminService _service;

        public AdminController(IAdminService service)
        {
            _service = service;
        }

        // Helper — call this at the top of every endpoint
        private bool IsAdmin() =>
            User.FindFirst("UserType")?.Value == "Admin";

        // ── Teacher ────────────────────────────────────────

        [HttpPost("create-teacher")]
        public async Task<IActionResult> CreateTeacher(CreateTeacherRequest request)
        {
            if (!IsAdmin()) return Forbid();
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var id = await _service.CreateTeacherAsync(schoolId, request);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "Teacher created successfully",
                Data = new { TeacherId = id }
            });
        }

        // ── Parent ─────────────────────────────────────────

        [HttpPost("create-parent")]
        public async Task<IActionResult> CreateParent(CreateParentRequest request)
        {
            if (!IsAdmin()) return Forbid();
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var id = await _service.CreateParentAsync(schoolId, request);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "Parent created successfully",
                Data = new { ParentId = id }
            });
        }

        // ── Student ────────────────────────────────────────

        [HttpPost("register-student")]
        public async Task<IActionResult> RegisterStudent(RegisterStudentRequest request)
        {
            if (!IsAdmin()) return Forbid();
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var id = await _service.RegisterStudentAsync(schoolId, request);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "Student registered successfully",
                Data = new { StudentId = id }
            });
        }

        [HttpPost("link-parent")]
        public async Task<IActionResult> LinkParent(LinkParentRequest request)
        {
            if (!IsAdmin()) return Forbid();
            if (!ModelState.IsValid)
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Invalid input" });

            await _service.LinkStudentToParentAsync(request);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "Student linked to parent successfully"
            });
        }

        // ── Users ──────────────────────────────────────────

        [HttpGet("users")]
        public async Task<IActionResult> GetUsers([FromQuery] string? type)
        {
            if (!IsAdmin()) return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var data = await _service.GetUsersAsync(schoolId, type);

            return Ok(new ApiResponse<object> { Success = true, Data = data });
        }

        [HttpGet("users/search")]
        public async Task<IActionResult> SearchUsers([FromQuery] string q)
        {
            if (!IsAdmin()) return Forbid();
            if (string.IsNullOrWhiteSpace(q))
                return BadRequest(new ApiResponse<object> { Success = false, Message = "Search term required" });

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var data = await _service.SearchUsersAsync(schoolId, q);

            return Ok(new ApiResponse<object> { Success = true, Data = data });
        }

        [HttpPut("users/{userId}/deactivate")]
        public async Task<IActionResult> DeactivateUser(string userId)
        {
            if (!IsAdmin()) return Forbid();

            await _service.DeactivateUserAsync(userId);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "User deactivated successfully"
            });
        }

        // ── Students list ──────────────────────────────────

        [HttpGet("students")]
        public async Task<IActionResult> GetStudents()
        {
            if (!IsAdmin()) return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var data = await _service.GetStudentsAsync(schoolId);

            return Ok(new ApiResponse<object> { Success = true, Data = data });
        }

        // ── School ─────────────────────────────────────────

        [HttpGet("stats")]
        public async Task<IActionResult> GetStats()
        {
            if (!IsAdmin()) return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var data = await _service.GetStatsAsync(schoolId);

            return Ok(new ApiResponse<object> { Success = true, Data = data });
        }

        [HttpGet("school")]
        public async Task<IActionResult> GetSchool()
        {
            if (!IsAdmin()) return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            var data = await _service.GetSchoolInfoAsync(schoolId);

            return Ok(new ApiResponse<object> { Success = true, Data = data });
        }

        [HttpPut("school")]
        public async Task<IActionResult> UpdateSchool(UpdateSchoolRequest request)
        {
            if (!IsAdmin()) return Forbid();

            var schoolId = User.FindFirst("SchoolId")!.Value;
            await _service.UpdateSchoolInfoAsync(schoolId, request);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Message = "School info updated successfully"
            });
        }
    }
}