namespace JuniorOSMS.API.Models.Responses
{
    public class ProfileResponse
    {
        public string UserId { get; set; } = string.Empty;
        public string UserType { get; set; } = string.Empty;
        public string FullName { get; set; } = string.Empty;

        public string? Email { get; set; }
        public string? Phone { get; set; }

        public string SchoolName { get; set; } = string.Empty;
        public string SchoolId { get; set; } = string.Empty;

        public string? AssignedClasses { get; set; }
        public List<dynamic>? Children { get; set; }
    }
}