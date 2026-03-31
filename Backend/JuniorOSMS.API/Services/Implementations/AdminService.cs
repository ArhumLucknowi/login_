using JuniorOSMS.API.Helpers;
using JuniorOSMS.API.Models.Requests;
using JuniorOSMS.API.Repositories.Interfaces;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class AdminService : IAdminService
    {
        private readonly IUserRepository _userRepo;
        private readonly IStudentRepository _studentRepo;
        private readonly ISchoolRepository _schoolRepo;

        public AdminService(IUserRepository userRepo, IStudentRepository studentRepo, ISchoolRepository schoolRepo)
        {
            _userRepo = userRepo;
            _studentRepo = studentRepo;
            _schoolRepo = schoolRepo;
        }

        public async Task<string> CreateTeacherAsync(string schoolId, CreateTeacherRequest request)
        {
            var (hash, salt) = PasswordHelper.HashPassword(request.Password);

            var userId = await _userRepo.CreateUserAsync(new
            {
                SchoolId = schoolId,
                UserType = "Teacher",
                request.FullName,
                request.Email,
                request.Phone,
                PasswordHash = hash,
                PasswordSalt = salt
            });

            await _userRepo.AssignTeacherToClassAsync(userId, schoolId, request.ClassName, request.Section ?? "");
            return userId;
        }

        public async Task<string> CreateParentAsync(string schoolId, CreateParentRequest request)
        {
            var (hash, salt) = PasswordHelper.HashPassword(request.Password);

            var userId = await _userRepo.CreateUserAsync(new
            {
                SchoolId = schoolId,
                UserType = "Parent",
                request.FullName,
                request.Email,
                request.Phone,
                PasswordHash = hash,
                PasswordSalt = salt
            });

            if (!string.IsNullOrEmpty(request.StudentId))
                await _studentRepo.LinkStudentToParentAsync(request.StudentId, userId);

            return userId;
        }

        public async Task<string> RegisterStudentAsync(string schoolId, RegisterStudentRequest request)
        {
            return await _studentRepo.RegisterStudentAsync(new
            {
                SchoolId = schoolId,
                request.FullName,
                DOB = request.DateOfBirth,
                request.Gender,
                request.ClassName,
                Section = request.Section ?? ""
            });
        }

        public async Task<bool> LinkStudentToParentAsync(LinkParentRequest request)
        {
            return await _studentRepo.LinkStudentToParentAsync(request.StudentId, request.ParentUserId);
        }

        public async Task<IEnumerable<dynamic>> GetUsersAsync(string schoolId, string? type)
        {
            return await _userRepo.GetUsersAsync(schoolId, type);
        }

        public async Task<IEnumerable<dynamic>> SearchUsersAsync(string schoolId, string searchTerm)
        {
            return await _userRepo.SearchUsersAsync(schoolId, searchTerm);
        }

        public async Task<bool> DeactivateUserAsync(string userId)
        {
            return await _userRepo.DeactivateUserAsync(userId);
        }

        public async Task<IEnumerable<dynamic>> GetStudentsAsync(string schoolId)
        {
            return await _studentRepo.GetStudentsAsync(schoolId);
        }

        public async Task<dynamic?> GetStatsAsync(string schoolId)
        {
            return await _schoolRepo.GetSchoolStatsAsync(schoolId);
        }

        public async Task<dynamic?> GetSchoolInfoAsync(string schoolId)
        {
            return await _schoolRepo.GetSchoolInfoAsync(schoolId);
        }

        public async Task<bool> UpdateSchoolInfoAsync(string schoolId, UpdateSchoolRequest request)
        {
            return await _schoolRepo.UpdateSchoolInfoAsync(new
            {
                SchoolId = schoolId,
                request.SchoolName,
                request.Address,
                request.Phone,
                request.Email,
                request.LogoUrl
            });
        }
    }
}