namespace JuniorOSMS.API.Repositories.Interfaces
{
    public interface IUserRepository
    {
        Task<string> CreateUserAsync(object request);
        Task<IEnumerable<dynamic>> GetUsersAsync(string schoolId, string type);
        Task<dynamic?> GetUserByIdAsync(string userId);
        Task<dynamic?> GetUserProfileAsync(string userId);
        Task<IEnumerable<dynamic>> SearchUsersAsync(string schoolId, string query);
        Task<bool> DeactivateUserAsync(string userId);
        Task<bool> AssignTeacherToClassAsync(string teacherId, string schoolId, string className, string section);
    }
}