namespace JuniorOSMS.API.Models.Responses
{
    public class ChildBirthdayResponse
    {
        public string StudentId { get; set; } = string.Empty;
        public string StudentName { get; set; } = string.Empty;
        public DateTime DateOfBirth { get; set; }

        public int AgeThisYear { get; set; }
        public bool HasBirthdayToday { get; set; }
    }
}