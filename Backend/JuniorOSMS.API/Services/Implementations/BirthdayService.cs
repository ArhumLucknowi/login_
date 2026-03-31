using JuniorOSMS.API.Models.Responses;
using JuniorOSMS.API.Repositories.Interfaces;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class BirthdayService : IBirthdayService
    {
        private readonly IBirthdayRepository _repo;

        public BirthdayService(IBirthdayRepository repo)
        {
            _repo = repo;
        }

        public async Task<IEnumerable<BirthdayResponse>> GetTodayAsync(string schoolId)
        {
            var data = await _repo.GetTodayBirthdaysAsync(schoolId);

            return data.Select(x => new BirthdayResponse
            {
                StudentId = x.StudentId,
                FullName = x.FullName,
                DateOfBirth = x.DateOfBirth,
                ClassName = x.ClassName,
                Section = x.Section,
                PhotoUrl = x.PhotoUrl,
                AgeThisYear = DateTime.Now.Year - ((DateTime)x.DateOfBirth).Year,
                DaysUntilBirthday = 0
            });
        }

        public async Task<IEnumerable<BirthdayResponse>> GetUpcomingAsync(string schoolId)
        {
            var data = await _repo.GetUpcomingBirthdaysMonthAsync(schoolId);

            return data.Select(x => new BirthdayResponse
            {
                StudentId = x.StudentId,
                FullName = x.FullName,
                DateOfBirth = x.DateOfBirth,
                ClassName = x.ClassName,
                Section = x.Section,
                PhotoUrl = x.PhotoUrl,
                AgeThisYear = DateTime.Now.Year - ((DateTime)x.DateOfBirth).Year,
                DaysUntilBirthday = ((DateTime)x.DateOfBirth).Day - DateTime.Now.Day
            });
        }

        public async Task<IEnumerable<BirthdayResponse>> GetIn3DaysAsync(string schoolId)
        {
            var data = await _repo.GetBirthdaysIn3DaysAsync(schoolId);

            return data.Select(x => new BirthdayResponse
            {
                StudentId = x.StudentId,
                FullName = x.FullName,
                DateOfBirth = x.DateOfBirth,
                ClassName = x.ClassName,
                Section = x.Section,
                PhotoUrl = x.PhotoUrl,
                AgeThisYear = DateTime.Now.Year - ((DateTime)x.DateOfBirth).Year,
                DaysUntilBirthday = ((DateTime)x.DateOfBirth - DateTime.Now).Days
            });
        }

        public async Task<MonthSummaryResponse?> GetSummaryAsync(string schoolId)
        {
            var x = await _repo.GetMonthBirthdaySummaryAsync(schoolId);

            if (x == null) return null;

            return new MonthSummaryResponse
            {
                BirthdaysPassed = x.BirthdaysPassed,
                BirthdaysUpcoming = x.BirthdaysUpcoming,
                TotalThisMonth = x.TotalThisMonth
            };
        }

        public async Task<ChildBirthdayResponse?> CheckChildAsync(string parentUserId)
        {
            var data = await _repo.CheckChildBirthdayAsync(parentUserId);

            var x = data.FirstOrDefault();
            if (x == null) return null;

            return new ChildBirthdayResponse
            {
                StudentId = x.StudentId,
                StudentName = x.StudentName,
                DateOfBirth = x.DateOfBirth,
                AgeThisYear = x.AgeThisYear,
                HasBirthdayToday = x.HasBirthdayToday
            };
        }
    }
}