namespace JuniorOSMS.API.Repositories.Interfaces
{
    public interface IStudentRepository
    {
        Task<string> RegisterStudentAsync(object request);
        Task<IEnumerable<dynamic>> GetStudentsAsync(string schoolId);
        Task<IEnumerable<dynamic>> GetStudentsByClassAsync(string schoolId, string className, string section);
        Task<IEnumerable<dynamic>> GetStudentsByTeacherAsync(string teacherId);
        Task<IEnumerable<dynamic>> GetChildrenByParentAsync(string parentId);
        Task<bool> LinkStudentToParentAsync(string parentId, string studentId);
    }
}