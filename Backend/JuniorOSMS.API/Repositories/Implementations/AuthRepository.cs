using Dapper;
using JuniorOSMS.API.Data;
using JuniorOSMS.API.Repositories.Interfaces;

namespace JuniorOSMS.API.Repositories.Implementations
{
    public class AuthRepository : IAuthRepository
    {
        private readonly DbContext _db;

        public AuthRepository(DbContext db)
        {
            _db = db;
        }

        public async Task<dynamic?> LoginAsync(string userId, string userType)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters();
                parameters.Add("@UserId", userId);
                parameters.Add("@UserType", userType);

                return await conn.QueryFirstOrDefaultAsync<dynamic>(
                    "sp_Login",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                throw new Exception("Error during login", ex);
            }
        }

        public async Task<bool> SaveOtpAsync(string userId, string otp)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters();
                parameters.Add("@UserId", userId);
                parameters.Add("@Otp", otp);

                await conn.ExecuteAsync(
                    "sp_SaveOTP",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return true;
            }
            catch (Exception ex)
            {
                throw new Exception("Error saving OTP", ex);
            }
        }

        public async Task<bool> VerifyOtpAsync(string userId, string otp)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters();
                parameters.Add("@UserId", userId);
                parameters.Add("@Otp", otp);

                var result = await conn.QueryFirstOrDefaultAsync<dynamic>(
                    "sp_VerifyOTP",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return result != null;
            }
            catch (Exception ex)
            {
                throw new Exception("Error verifying OTP", ex);
            }
        }

        public async Task<bool> ResetPasswordAsync(string userId, string otp, string newHash, string newSalt)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters();
                parameters.Add("@UserId", userId);
                parameters.Add("@Otp", otp);
                parameters.Add("@NewHash", newHash);
                parameters.Add("@NewSalt", newSalt);

                var rows = await conn.ExecuteAsync(
                    "sp_ResetPassword",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return rows > 0;
            }
            catch (Exception ex)
            {
                throw new Exception("Error resetting password", ex);
            }
        }

        public async Task<bool> LogoutAsync(string userId)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters();
                parameters.Add("@UserId", userId);

                await conn.ExecuteAsync(
                    "sp_Logout",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return true;
            }
            catch (Exception ex)
            {
                throw new Exception("Error logging out", ex);
            }
        }
    }
}