using JuniorOSMS.API.Models.Responses;

namespace JuniorOSMS.API.Services.Interfaces
{
    public interface IBirthdayService
    {
        Task<IEnumerable<BirthdayResponse>> GetTodayAsync(string schoolId);
        Task<IEnumerable<BirthdayResponse>> GetUpcomingAsync(string schoolId);
        Task<IEnumerable<BirthdayResponse>> GetIn3DaysAsync(string schoolId);
        Task<MonthSummaryResponse?> GetSummaryAsync(string schoolId);
        Task<ChildBirthdayResponse?> CheckChildAsync(string studentId);
    }
}