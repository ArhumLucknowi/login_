using JuniorOSMS.API.Repositories.Interfaces;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class StudentService : IStudentService
    {
        private readonly IStudentRepository _repo;

        public StudentService(IStudentRepository repo)
        {
            _repo = repo;
        }

        public async Task<IEnumerable<dynamic>> GetChildrenByParentAsync(string parentUserId)
        {
            return await _repo.GetChildrenByParentAsync(parentUserId);
        }
    }
}