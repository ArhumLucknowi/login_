using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using JuniorOSMS.API.Services.Interfaces;
using JuniorOSMS.API.Models.Responses;

namespace JuniorOSMS.API.Controllers
{
    [ApiController]
    [Route("api/parent")]
    [Authorize]
    public class ParentController : ControllerBase
    {
        private readonly IStudentService _studentService;

        public ParentController(IStudentService studentService)
        {
            _studentService = studentService;
        }

        [HttpGet("children")]
        public async Task<IActionResult> GetChildren()
        {
            var role = User.FindFirst("UserType")?.Value;
            if (role != "Parent") return Forbid();

            var parentId = User.FindFirst("UserId")!.Value;
            var result = await _studentService.GetChildrenByParentAsync(parentId);

            return Ok(new ApiResponse<object> { Success = true, Data = result });
        }
    }
}