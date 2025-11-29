import '../../../flavors.dart';

class EndpointConstants {
  EndpointConstants._();

  static String kGetCountries = "/api/v1/student/countries";
  static String kLogin = "/api/v1/teacher/login";
  static String kGetUserData = "/api/v1/teacher/profile";
  static String kRegister = "/api/v1/teacher/register";
  static String kResendOtp = "/api/v1/teacher/resend-otp";
  static String kSendOtp = "/api/v1/teacher/verify-otp-active";
  static String kSendOtpForgotPassword = "/api/v1/teacher/verify-otp-password";
  static String kForgotPassword = "/api/v1/teacher/forgot-password";
  static String kResetPassword = "/api/v1/teacher/reset-password";
  static String kGetRewayat = "/api/v1/teacher/rewayat";
  static String kGetPlans = "/api/v1/teacher/plans";
  static String kGetVirsualClassroom = "/api/v1/teacher/virtual-classrooms";
  static String kRegisterPlan = "/api/v1/teacher/register/plan";
  static String kContactUs = "/api/v1/teacher/contact-us";
  static String kHomeData = "/api/v1/teacher/home";
  static String kGetStudentMedals(int studentId) =>
      "/api/v1/teacher/students/$studentId/medals";
  static String kSuggestions = "/api/v1/teacher/suggestions";
  static String kComplains = "/api/v1/teacher/complaints";

  static String kGetStudentCertificates(int studentId) =>
      "/api/v1/teacher/students/$studentId/certificates";
  static String kGetClassroomLink = "/api/v1/teacher/classroom/link";
  static String kEnterClassroom = "/api/v1/teacher/classrooms/enter";
  static String kApologies = "/api/v1/teacher/apologies";
  static String kVacationsRequests = "/api/v1/teacher/vacations-request";
  static String kRequestChangePlan = "/api/v1/teacher/request/change-plan";
  static String kGetTeacherPlan = "/api/v1/teacher/profile/plan";
  static String kRequestChangeSessionTime = "/api/v1/teacher/change-time";
  static String kStudentsChats = "/api/v1/teacher/students/messages";
  static String kAdminChats = "/api/v1/teacher/admin/messages";
  static String kUpdateAccountInformation = "/api/v1/teacher/profile";
  static String kRequestChangeDays = "/api/v1/teacher/request/change-days";
  static String kGetYears = "/api/v1/teacher/reports/years";
  static String kGetMonths(int year) => "/api/v1/teacher/reports/$year/months";
  static String kGetReports(int year, int month) =>
      "/api/v1/teacher/reports/$year/$month";
  static String kGetReportPdf(int year, int month) =>
      "${Flavor.baseUrl}/api/v1/teacher/reports/$year/$month/print";
  static String kGetSupervisorReport(String date) =>
      "/api/v1/teacher/reports/$date";
  static String kSupervisorReportChat(int reportId) =>
      "/api/v1/teacher/reports/$reportId/chat";
  static String kGetWorkDays = "/api/v1/teacher/work-days";
  static String kChangePassword = "/api/v1/teacher/password";
  static String kGetFaqs = "/api/v1/teacher/faqs";
  static String kAboutUs = "/api/v1/teacher/about-us";
  static String kHowToUse = "/api/v1/teacher/how-to-use";
  static String kGetCourses = "/api/v1/teacher/courses";

  static String studentChatReplyById(int chatId) =>
      "$kStudentsChats/$chatId/reply";
  static String adminChatReplyById(int chatId) => "$kAdminChats/$chatId/reply";
  static String kGetCertificatePdf(int certificateId) =>
      "${Flavor.baseUrl}/api/v1/teacher/certificates/$certificateId";
  static String kGetTeachers = "/api/v1/teacher/exams/teachers";
  static String kGetTeachersDays(int teacherId) =>
      "/api/v1/teacher/exams/teachers/$teacherId/days";
  static String kGetTeachersTimes(int teacherId, String date) =>
      "/api/v1/teacher/exams/teachers/$teacherId/days/$date/times";
  static String kApplyExam = "/api/v1/teacher/exams";
  static String kTeacherEyes =
      "${Flavor.baseUrl}/api/v1/teacher/participation/eyes";
  static String kParticipateMahra =
      "${Flavor.baseUrl}/api/v1/teacher/participation/skilled";
  static String kGetExams = "/api/v1/teacher/exams";
  static String kGetExamResult(int examId) =>
      "/api/v1/teacher/exams/$examId/result";
  static String kEditExam(int examId) => "/api/v1/teacher/exams/$examId/time";
  static String kGetStudents = "/api/v1/teacher/students";
  static String kGetStudentAttendanceLogs(int studentId) =>
      "/api/v1/teacher/students/$studentId/logs";
  static String kDeleteStudentAttendanceLog(
          int studentId, int attendanceLogId) =>
      "/api/v1/teacher/students/$studentId/logs/$attendanceLogId/delete";
  static String kGetStudentAttendanceLogDetails(
          int studentId, int attendanceLogId) =>
      "/api/v1/teacher/students/$studentId/logs/$attendanceLogId";
  static String kEditStudentAttendanceLog(int studentId, int attendanceLogId) =>
      "/api/v1/teacher/students/$studentId/logs/$attendanceLogId/edit";
  static String kGetStudentAbsenceLogs(int studentId) =>
      "/api/v1/teacher/students/$studentId/absence";
  static String kGetStudentAbsenceDetails(int studentId, int absenceId) =>
      "/api/v1/teacher/students/$studentId/absence/$absenceId";
  static String kEditStudentAbsenceLog(int studentId, int absenceId) =>
      "/api/v1/teacher/students/$studentId/absence/$absenceId/edit";
  static String kSendMessageForStudent(int studentId) =>
      "/api/v1/teacher/students/$studentId/messages";
  static String kSendMessageForAllStudents =
      "/api/v1/teacher/students/messages";
  static String kStudentExcuseRequest(int studentId) =>
      "/api/v1/teacher/students/$studentId/excuses";
  static String kGetStudentInfo(int studentId) =>
      "/api/v1/teacher/students/$studentId";
  static String kGetMonthlyReport = "/api/v1/teacher/monthly-reports";
  static String kGetMonthlyReportDetails(String date) =>
      "/api/v1/teacher/monthly-reports/$date/show";

  // Medals & Certificates (teacher-level selections)
  static String kTeacherRewaya = "/api/v1/teacher/rewaya";
  static String kTeacherMedals = "/api/v1/teacher/medals";
  static String kAssignStudentMedal(int studentId) =>
      "/api/v1/teacher/students/$studentId/medals";

  static String kEnterStudentExamDegree(int examId) =>
      "/api/v1/teacher/exams/$examId/result";
  static String kGetStudentExamDetails(int examId) =>
      "/api/v1/teacher/exams/$examId/result";
  static String kGetExamSchedule = "/api/v1/teacher/exams/time/edit";
  static String kEditExamSchedule = "/api/v1/teacher/exams/time/update";
}
