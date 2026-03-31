using JuniorOSMS.API.Models.Requests;

namespace JuniorOSMS.API.Services.Interfaces
{
    public interface IAdminService
    {
        Task<string> CreateTeacherAsync(string schoolId, CreateTeacherRequest request);
        Task<string> CreateParentAsync(string schoolId, CreateParentRequest request);
        Task<string> RegisterStudentAsync(string schoolId, RegisterStudentRequest request);
        Task<bool> LinkStudentToParentAsync(LinkParentRequest request);

        Task<IEnumerable<dynamic>> GetUsersAsync(string schoolId, string? type);
        Task<IEnumerable<dynamic>> SearchUsersAsync(string schoolId, string searchTerm);
        Task<bool> DeactivateUserAsync(string userId);

        Task<IEnumerable<dynamic>> GetStudentsAsync(string schoolId);

        Task<dynamic?> GetStatsAsync(string schoolId);
        Task<dynamic?> GetSchoolInfoAsync(string schoolId);
        Task<bool> UpdateSchoolInfoAsync(string schoolId, UpdateSchoolRequest request);
    }
}