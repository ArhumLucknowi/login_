using BCrypt.Net;

namespace JuniorOSMS.API.Helpers
{
    public static class PasswordHelper
    {
        public static (string hash, string salt) HashPassword(string password)
        {
            var hash = BCrypt.Net.BCrypt.HashPassword(password, 11);
            return (hash, "");
        }

        public static bool VerifyPassword(string password, string hash)
        {
            return BCrypt.Net.BCrypt.Verify(password, hash);
        }
    }
}