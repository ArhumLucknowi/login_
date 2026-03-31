namespace JuniorOSMS.API.Services.Interfaces
{
    public interface IStudentService
    {
        Task<IEnumerable<dynamic>> GetChildrenByParentAsync(string parentUserId);
    }
}