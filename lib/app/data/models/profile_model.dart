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

  Map<String, dynamic> toJson() {
    return {
      'doctor': doctor?.toJson(),
      'education': education?.toJson(),
      'workExperience': workExperience?.map((e) => e.toJson()).toList(),
      'certificates': certificates?.map((e) => e.toJson()).toList(),
    };
  }
}
