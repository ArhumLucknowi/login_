using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Repositories.Interfaces;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class ProfileService : IProfileService
    {
        private readonly IUserRepository _repo;

        public ProfileService(IUserRepository repo)
        {
            _repo = repo;
        }

        public async Task<ProfileResponse?> GetProfileAsync(string userId)
        {
            var u = await _repo.GetUserProfileAsync(userId);

            if (u == null) return null;

            return new ProfileResponse
            {
                UserId = u.UserId,
                UserType = u.UserType,
                FullName = u.FullName,
                Email = u.Email,
                Phone = u.Phone,
                SchoolName = u.SchoolName,
                SchoolId = u.SchoolId,
                AssignedClasses = u.AssignedClasses,
                Children = u.Children
            };
        }
    }
}