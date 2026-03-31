using System.ComponentModel.DataAnnotations;

namespace JuniorOSMS.API.Models.Requests
{
    public class LinkParentRequest
    {
        [Required]
        public string StudentId { get; set; } = string.Empty;

        [Required]
        public string ParentUserId { get; set; } = string.Empty;
    }
}