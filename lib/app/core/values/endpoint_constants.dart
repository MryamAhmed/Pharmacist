class EndpointConstants {
  EndpointConstants._();
  static String kLogin = "/api/Auth/login";
  static String kRegister = "/api/Auth/register";
  static String kGetDegrees = "/api/Lookup/Degrees";
  static String kGetGraduateLevels = "/api/Lookup/Graduate-levels";
  static String kGetJobStatuses = "/api/Lookup/Job-statuses";
  static String kGetJobTypes = "/api/Lookup/Job-types";
  static String kGetCategories = "/api/Lookup/Categorise";
  static String kGetSubCategories = "/api/Lookup/SubCategorise";
  static String kGetPositionLevels = "/api/Lookup/Position-levels";
  static String kGetWorkplaceTypes = "/api/Lookup/Workplace-types";
  static String kGetCities = "/api/Lookup/Cities";
  static String kGetNationalities = "/api/Lookup/Nationalities";
  static String kGetAreas(int id) => "/api/Lookup/Areas/$id";
  static String kGetUniversities = "/api/Lookup/Universities";
  static String kGetFaculties(int id) => "/api/Lookup/Faculties/$id";
  static String kUpdateEducationDetails = "/api/DoctorProfile/Update-Education";
  static String kUpdateProfileDetails =
      "/api/DoctorProfile/Update-Profile-Details";
  static String kUpdateJobExperience = "/api/DoctorProfile/Update-Experience";
  static String kUpdateCertificates = "/api/DoctorProfile/Update-Certificates";
  static String kUpdateSkills = "/api/DoctorProfile/Update-Skill";
  static String kAddSkill = "/api/Skill";
  static String kGetSkills = "/api/Skill";
  static String kGetJobs = "/api/Jobs";
  static String kGetSavedJobs = "/api/SavedJobs";
  static String kSaveJob(String id) => "/api/SavedJobs/SaveJob/$id";
  static String kRemoveSavedJob(String id) =>
      "/api/SavedJobs/RemoveSavedJob/$id";
  static String kGetJobDetails(String id) => "/api/Jobs/$id";
  static String kApplyForJob = "/api/Applications";
  static String kGetProfile = "/api/DoctorProfile";
  static String kForgotPassword = "/api/Auth/Send-Otp";
  static String kConfirmOtp = "/api/Auth/Confirm-Otp";
  static String kResetPassword = "/api/Auth/reset-password";
  static String kChangePassword = "/api/Auth/Change-password";
}
