using Dapper;
using JuniorOSMS.API.Data;
using JuniorOSMS.API.Repositories.Interfaces;

namespace JuniorOSMS.API.Repositories.Implementations
{
    public class StudentRepository : IStudentRepository
    {
        private readonly DbContext _db;

        public StudentRepository(DbContext db)
        {
            _db = db;
        }

        public async Task<string> RegisterStudentAsync(object request)
        {
            try
            {
                using var conn = _db.GetConnection();

                var parameters = new DynamicParameters(request);
                parameters.Add("@StudentId", dbType: System.Data.DbType.String, size: 50, direction: System.Data.ParameterDirection.Output);

                await conn.ExecuteAsync(
                    "sp_RegisterStudent",
                    parameters,
                    commandType: System.Data.CommandType.StoredProcedure);

                return parameters.Get<string>("@StudentId");
            }
            catch (Exception ex)
            {
                throw new Exception("Error registering student", ex);
            }
        }

        public async Task<IEnumerable<dynamic>> GetStudentsAsync(string schoolId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetStudents",
                new { SchoolId = schoolId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> GetStudentsByClassAsync(string schoolId, string className, string section)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetStudentsByClass",
                new { SchoolId = schoolId, ClassName = className, Section = section },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> GetStudentsByTeacherAsync(string teacherId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetStudentsByTeacher",
                new { TeacherId = teacherId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<dynamic>> GetChildrenByParentAsync(string parentId)
        {
            using var conn = _db.GetConnection();

            return await conn.QueryAsync(
                "sp_GetChildrenByParent",
                new { ParentUserId = parentId },
                commandType: System.Data.CommandType.StoredProcedure);
        }

        public async Task<bool> LinkStudentToParentAsync(string studentId, string parentUserId)
        {
            using var conn = _db.GetConnection();

            await conn.ExecuteAsync(
                "sp_LinkStudentToParent",
                new { StudentId = studentId, ParentUserId = parentUserId },
                commandType: System.Data.CommandType.StoredProcedure);

            return true;
        }
    }
}