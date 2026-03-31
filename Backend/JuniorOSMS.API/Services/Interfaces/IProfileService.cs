using JuniorOSMS.API.Models.Responses;

namespace JuniorOSMS.API.Services.Interfaces
{
    public interface IProfileService
    {
        Task<ProfileResponse?> GetProfileAsync(string userId);
    }
}