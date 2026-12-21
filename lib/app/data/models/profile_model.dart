import 'package:job_finder/app/data/models/certificate_model.dart';
import 'package:job_finder/app/data/models/skill_model.dart';

import 'doctor_response_model.dart';
import 'education_response_model.dart';
import 'experience_response_model.dart';

class ProfileModel {
  final DoctorResponseModel? doctor;
  final EducationResponseModel? education;
  final List<ExperienceResponseModel>? workExperience;
  final List<CertificateModel>? certificates;
  final List<SkillModel>? skills;
  @override
  ProfileModel({
    required this.doctor,
    required this.education,
    required this.workExperience,
    required this.certificates,
    required this.skills,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      doctor: DoctorResponseModel.fromJson(json['doctor']),
      education: EducationResponseModel.fromJson(json['education']),
      workExperience: (json['workExperience'] as List)
          .map((e) => ExperienceResponseModel.fromJson(e))
          .toList(),
      certificates: (json['certificates'] as List)
          .map((e) => CertificateModel.fromJson(e))
          .toList(),
      skills: (json['skills'] as List)
          .map((e) => SkillModel.fromJson(e))
          .toList(),
    );
  }

  /// Profile completion, 0-100, calculated locally (the backend has no such
  /// endpoint). Five sections weigh 20% each: about me, education, work
  /// experience, skills and certificates. About me and education count
  /// partially, by the share of their fields that are filled in.
  int get completionPercentage {
    bool filled(Object? v) => v is String ? v.trim().isNotEmpty : v != null;
    double ratio(List<bool> fields) =>
        fields.isEmpty ? 0 : fields.where((e) => e).length / fields.length;

    final d = doctor;
    final aboutMe = d == null
        ? 0.0
        : ratio([
            filled(d.nationalityId),
            filled(d.profilePicture),
            filled(d.dateOfBirth),
            filled(d.gender),
            filled(d.idNumber),
            filled(d.phoneNumber),
            filled(d.cityId),
            filled(d.preferredWorkAreaId),
            filled(d.yearsOfExperience),
            d.languages.isNotEmpty,
          ]);

    final e = education;
    final educationRatio = e == null
        ? 0.0
        : ratio([
            filled(e.university),
            filled(e.faculty),
            filled(e.degree),
            filled(e.specification),
            filled(e.graduationYear),
            filled(e.graduationLevel),
          ]);

    final experience = (workExperience?.isNotEmpty ?? false) ? 1.0 : 0.0;
    final skillsRatio = (skills?.isNotEmpty ?? false) ? 1.0 : 0.0;
    final certificatesRatio = (certificates?.isNotEmpty ?? false) ? 1.0 : 0.0;

    final total =
        (aboutMe + educationRatio + experience + skillsRatio + certificatesRatio) /
        5;
    return (total * 100).round().clamp(0, 100);
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor': doctor?.toJson(),
      'education': education?.toJson(),
      'workExperience': workExperience?.map((e) => e.toJson()).toList(),
      'certificates': certificates?.map((e) => e.toJson()).toList(),
    };
  }
}
