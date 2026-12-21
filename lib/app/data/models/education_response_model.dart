class EducationResponseModel {
  final String? university;
  final String? faculty;
  final String? degree;
  final String? specification;
  final int? graduationYear;
  final String? graduationLevel;
  final int? universityId;
  final int? facultyId;
  final int? degreeId;
  final int? graduationLevelId;

  EducationResponseModel({
    required this.university,
    required this.faculty,
    required this.degree,
    required this.specification,
    required this.graduationYear,
    required this.graduationLevel,
    this.universityId,
    this.facultyId,
    this.degreeId,
    this.graduationLevelId,
  });

  Map<String, dynamic> toJson() {
    return {
      "university": university,
      "faculty": faculty,
      "degree": degree,
      "specification": specification,
      "graduationYear": graduationYear,
      "graduationLevel": graduationLevel,
    };
  }

  factory EducationResponseModel.fromJson(Map<String, dynamic>? json) {
    return EducationResponseModel(
      university: json?["university"],
      faculty: json?["faculty"],
      degree: json?["degree"],
      specification: json?["specification"],
      graduationYear: json?["graduationYear"],
      graduationLevel: json?["graduationLevel"],
      universityId: json?["universityId"],
      facultyId: json?["facultyId"],
      degreeId: json?["degreeId"],
      graduationLevelId: json?["graduationLevelId"],
    );
  }
}
