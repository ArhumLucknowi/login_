using Dapper;
using JuniorOSMS.API.Data;
using JuniorOSMS.API.Repositories.Interfaces;

namespace JuniorOSMS.API.Repositories.Implementations
{
    public class SchoolRepository : ISchoolRepository
    {
        private readonly DbContext _db;

        public SchoolRepository(DbContext db)
        {
            _db = db;
        }

        public async Task<dynamic?> GetSchoolInfoAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryFirstOrDefaultAsync(
                "sp_GetSchoolInfo",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<bool> UpdateSchoolInfoAsync(object request)
        {
            using var conn = _db.GetConnection();

            await conn.ExecuteAsync(
                "sp_UpdateSchoolInfo",
                request,
                commandType: System.Data.CommandType.StoredProcedure);

            return true;
        }

        public async Task<dynamic?> GetSchoolStatsAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryFirstOrDefaultAsync(
                "sp_GetSchoolStats",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }
    }
}