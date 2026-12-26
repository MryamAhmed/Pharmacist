import 'package:get/get.dart';

import '../modules/auth_modules/forget_password/bindings/forget_password_binding.dart';
import '../modules/auth_modules/forget_password/views/confirm_otp_view.dart';
import '../modules/auth_modules/forget_password/views/forget_password_view.dart';
import '../modules/auth_modules/forget_password/views/reset_password_view.dart';
import '../modules/auth_modules/login/bindings/login_binding.dart';
import '../modules/auth_modules/login/views/login_view.dart';
import '../modules/auth_modules/register/bindings/register_binding.dart';
import '../modules/auth_modules/register/views/register_view.dart';
import '../modules/change_password/bindings/change_password_binding.dart';
import '../modules/change_password/views/change_password_view.dart';
import '../modules/complete_user_date/bindings/complete_user_date_binding.dart';
import '../modules/complete_user_date/views/complete_user_date_view.dart';
import '../modules/edit_profile_modules/edit_about_me_data/bindings/edit_about_me_data_binding.dart';
import '../modules/edit_profile_modules/edit_about_me_data/views/edit_about_me_data_view.dart';
import '../modules/edit_profile_modules/edit_certificates/bindings/edit_certificates_binding.dart';
import '../modules/edit_profile_modules/edit_certificates/views/add_certificate_view.dart';
import '../modules/edit_profile_modules/edit_certificates/views/edit_certificates_view.dart';
import '../modules/edit_profile_modules/edit_education_data/bindings/edit_education_data_binding.dart';
import '../modules/edit_profile_modules/edit_education_data/views/edit_education_data_view.dart';
import '../modules/edit_profile_modules/edit_skills/bindings/edit_skills_binding.dart';
import '../modules/edit_profile_modules/edit_skills/views/edit_skills_view.dart';
import '../modules/edit_profile_modules/edit_work_experience_data/bindings/edit_work_experience_data_binding.dart';
import '../modules/edit_profile_modules/edit_work_experience_data/views/edit_work_experience_data_view.dart';
import '../modules/home_modules/app_navigation/bindings/app_navigation_binding.dart';
import '../modules/home_modules/app_navigation/views/app_navigation_view.dart';
import '../modules/home_modules/home/bindings/home_binding.dart';
import '../modules/home_modules/home/views/home_view.dart';
import '../modules/home_modules/job_search/bindings/job_search_binding.dart';
import '../modules/home_modules/job_search/views/job_search_view.dart';
import '../modules/home_modules/job_search/views/set_filter_view.dart';
import '../modules/home_modules/profile/bindings/profile_binding.dart';
import '../modules/home_modules/profile/views/profile_view.dart';
import '../modules/home_modules/saved_jobs/bindings/saved_jobs_binding.dart';
import '../modules/home_modules/saved_jobs/views/saved_jobs_view.dart';
import '../modules/job_details/bindings/job_details_binding.dart';
import '../modules/job_details/views/job_details_view.dart';
import '../modules/legal/views/legal_view.dart';
import '../modules/notifications/bindings/notifications_binding.dart';
import '../modules/notifications/views/notifications_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/preview_image/bindings/preview_image_binding.dart';
import '../modules/preview_image/views/preview_image_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/support/views/support_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.COMPLETE_USER_DATE,
      page: () => const CompleteUserDateView(),
      binding: CompleteUserDateBinding(),
    ),
    GetPage(
      name: _Paths.APP_NAVIGATION,
      page: () => const AppNavigationView(),
      bindings: [
        AppNavigationBinding(),
        HomeBinding(),
        SavedJobsBinding(),
        JobSearchBinding(),
        ProfileBinding(),
      ],
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SAVED_JOBS,
      page: () => const SavedJobsView(),
      binding: SavedJobsBinding(),
    ),
    GetPage(
      name: _Paths.FORGET_PASSWORD,
      page: () => const ForgetPasswordView(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.CONFIRM_OTP,
      page: () => const ConfirmOtpView(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.JOB_DETAILS,
      page: () => const JobDetailsView(),
      binding: JobDetailsBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEARCH,
      page: () => const JobSearchView(),
      binding: JobSearchBinding(),
    ),
    GetPage(
      name: _Paths.SET_FILTER,
      page: () => const SetFilterView(),
      binding: JobSearchBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATIONS,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_CERTIFICATES,
      page: () => const EditCertificatesView(),
      binding: EditCertificatesBinding(),
    ),
    GetPage(
      name: _Paths.ADD_CERTIFICATE,
      page: () => const AddCertificateView(),
      binding: EditCertificatesBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_SKILLS,
      page: () => const EditSkillsView(),
      binding: EditSkillsBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_ABOUT_ME_DATA,
      page: () => const EditAboutMeDataView(),
      binding: EditAboutMeDataBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_EDUCATION_DATA,
      page: () => const EditEducationDataView(),
      binding: EditEducationDataBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_WORK_EXPERIENCE_DATA,
      page: () => const EditWorkExperienceDataView(),
      binding: EditWorkExperienceDataBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.PREVIEW_IMAGE,
      page: () => const PreviewImageView(),
      binding: PreviewImageBinding(),
    ),
    GetPage(name: _Paths.TERMS, page: () => const LegalView.terms()),
    GetPage(
      name: _Paths.PRIVACY_POLICY,
      page: () => const LegalView.privacyPolicy(),
    ),
    GetPage(name: _Paths.SUPPORT, page: () => const SupportView()),
  ];
}
