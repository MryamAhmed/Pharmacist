class EducationRequestModel {
  final int? university;
  final int? faculty;
  final int? degree;
  final String? specification;
  final int? graduationYear;
  final int? graduationLevel;

  EducationRequestModel({
    required this.university,
    required this.faculty,
    required this.degree,
    required this.specification,
    required this.graduationYear,
    required this.graduationLevel,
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

  factory EducationRequestModel.fromJson(Map<String, dynamic> json) {
    return EducationRequestModel(
      university: json["university"],
      faculty: json["faculty"],
      degree: json["degree"],
      specification: json["specification"],
      graduationYear: json["graduationYear"],
      graduationLevel: json["graduationLevel"],
    );
  }
}
