using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace JuniorOSMS.API.Controllers
{
    [ApiController]
    [Route("api/users")]
    public class ProfileController : ControllerBase
    {
        private readonly IProfileService _service;

        public ProfileController(IProfileService service)
        {
            _service = service;
        }

        [Authorize]
        [HttpGet("profile")]
        public async Task<IActionResult> GetProfile()
        {
            var userId = User.FindFirst("UserId")!.Value;

            var data = await _service.GetProfileAsync(userId);

            return Ok(new ApiResponse<object>
            {
                Success = true,
                Data = data
            });
        }
    }
}