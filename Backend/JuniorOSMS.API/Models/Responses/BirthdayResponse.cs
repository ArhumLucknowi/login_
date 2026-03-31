namespace JuniorOSMS.API.Models.Responses
{
    public class BirthdayResponse
    {
        public string StudentId { get; set; } = string.Empty;
        public string FullName { get; set; } = string.Empty;
        public DateTime DateOfBirth { get; set; }
        public string ClassName { get; set; } = string.Empty;
        public string? Section { get; set; }
        public string? PhotoUrl { get; set; }

        public int AgeThisYear { get; set; }
        public int DaysUntilBirthday { get; set; }
    }
}