class ExperienceRequestModel {
  final String pharmacyName;
  final String jobTitle;
  final String startDate;
  final String endDate;
  final bool isCurrent;

  ExperienceRequestModel({
    required this.pharmacyName,
    required this.jobTitle,
    required this.startDate,
    required this.endDate,
    required this.isCurrent,
  });

  factory ExperienceRequestModel.fromJson(Map<String, dynamic> json) {
    return ExperienceRequestModel(
      pharmacyName: json['pharmacyName'] ?? '',
      jobTitle: json['jobTitle'] ?? '',
      startDate: json['startDate'],
      endDate: json['endDate'],
      isCurrent: json['isCurrent'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pharmacyName': pharmacyName,
      'jobTitle': jobTitle,
      'startDate': startDate.isEmpty ? null : startDate,
      'endDate': endDate.isEmpty ? null : endDate,
      'isCurrent': isCurrent,
    };
  }

  static List<Map<String, dynamic>> workExperienceListToJson(
    List<ExperienceRequestModel> list,
  ) {
    return list.map((e) => e.toJson()).toList();
  }
}
