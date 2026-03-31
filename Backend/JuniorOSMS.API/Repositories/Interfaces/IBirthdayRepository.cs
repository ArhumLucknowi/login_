using System.Collections.Generic;
using System.Threading.Tasks;

namespace JuniorOSMS.API.Repositories.Interfaces
{
    public interface IBirthdayRepository
    {
        Task<IEnumerable<dynamic>> GetTodayBirthdaysAsync(string schoolId);

        Task<IEnumerable<dynamic>> GetUpcomingBirthdaysMonthAsync(string schoolId);

        Task<IEnumerable<dynamic>> GetBirthdaysIn3DaysAsync(string schoolId);

        Task<dynamic?> GetMonthBirthdaySummaryAsync(string schoolId);

        Task<IEnumerable<dynamic>> CheckChildBirthdayAsync(string parentUserId);
    }
}