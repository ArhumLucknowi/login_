using Dapper;
using JuniorOSMS.API.Data;
using JuniorOSMS.API.Repositories.Interfaces;

namespace JuniorOSMS.API.Repositories.Implementations
{
    public class UserRepository : IUserRepository
    {
        private readonly DbContext _db;

        public UserRepository(DbContext db)
        {
            _db = db;
        }

        public async Task<string> CreateUserAsync(object request)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters(request);
                parameters.Add("@NewUserId", dbType: System.Data.DbType.String, size: 50, direction: System.Data.ParameterDirection.Output);

                await conn.ExecuteAsync(
                    "sp_CreateUser",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return parameters.Get<string>("@NewUserId");
            }
            catch (Exception ex)
            {
                throw new Exception("Error creating user", ex);
            }
        }

        public async Task<IEnumerable<dynamic>> GetUsersAsync(string schoolId, string? userType)
        {
            try
            {
                using var conn = _db.GetConnection();

                return await conn.QueryAsync(
                    "sp_GetUsers",
                    new { SchoolId = schoolId, UserType = userType },
                    commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                throw new Exception("Error fetching users", ex);
            }
        }

        public async Task<dynamic?> GetUserByIdAsync(string userId)
        {
            try
            {
                using var conn = _db.GetConnection();

                return await conn.QueryFirstOrDefaultAsync(
                    "sp_GetUserById",
                    new { UserId = userId },
                    commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                throw new Exception("Error fetching user", ex);
            }
        }

        public async Task<dynamic?> GetUserProfileAsync(string userId)
        {
            try
            {
                using var conn = _db.GetConnection();

                return await conn.QueryFirstOrDefaultAsync(
                    "sp_GetUserProfile",
                    new { UserId = userId },
                    commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                throw new Exception("Error fetching profile", ex);
            }
        }

        public async Task<IEnumerable<dynamic>> SearchUsersAsync(string schoolId, string searchTerm)
        {
            try
            {
                using var conn = _db.GetConnection();

                return await conn.QueryAsync(
                    "sp_SearchUsers",
                    new { SchoolId = schoolId, SearchTerm = searchTerm },
                    commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                throw new Exception("Error searching users", ex);
            }
        }

        public async Task<bool> DeactivateUserAsync(string userId)
        {
            try
            {
                using var conn = _db.GetConnection();

                await conn.ExecuteAsync(
                    "sp_DeactivateUser",
                    new { UserId = userId },
                    commandType: System.Data.CommandType.StoredProcedure);

                return true;
            }
            catch (Exception ex)
            {
                throw new Exception("Error deactivating user", ex);
            }
        }

        public async Task<bool> AssignTeacherToClassAsync(string teacherId, string schoolId, string className, string section)
        {
            try
            {
                using var conn = _db.GetConnection();

                await conn.ExecuteAsync(
                    "sp_AssignTeacherToClass",
                    new { TeacherId = teacherId, SchoolId = schoolId, ClassName = className, Section = section },
                    commandType: System.Data.CommandType.StoredProcedure);

                return true;
            }
            catch (Exception ex)
            {
                throw new Exception("Error assigning teacher", ex);
            }
        }
    }
}