using Dapper;
using JuniorOSMS.API.Data;
using JuniorOSMS.API.Repositories.Interfaces;

namespace JuniorOSMS.API.Repositories.Implementations
{
    public class BirthdayRepository : IBirthdayRepository
    {
        private readonly DbContext _db;

        public BirthdayRepository(DbContext db)
        {
            _db = db;
        }

        public async Task<IEnumerable<dynamic>> GetTodayBirthdaysAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetTodayBirthdays",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> GetUpcomingBirthdaysMonthAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetUpcomingBirthdaysMonth",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> GetBirthdaysIn3DaysAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetBirthdaysIn3Days",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<dynamic?> GetMonthBirthdaySummaryAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryFirstOrDefaultAsync(
                "sp_GetMonthBirthdaySummary",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> CheckChildBirthdayAsync(string parentUserId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_CheckChildBirthday",
                new { ParentUserId = parentUserId },
                commandType: System.Data.CommandType.StoredProcedure);
        }
    }
}