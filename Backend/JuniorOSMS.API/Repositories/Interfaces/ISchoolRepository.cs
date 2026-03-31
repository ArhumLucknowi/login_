namespace JuniorOSMS.API.Repositories.Interfaces
{
    public interface ISchoolRepository
    {
        Task<dynamic?> GetSchoolInfoAsync(string schoolId);
        Task<bool> UpdateSchoolInfoAsync(object request);
        Task<dynamic?> GetSchoolStatsAsync(string schoolId);
    }
}