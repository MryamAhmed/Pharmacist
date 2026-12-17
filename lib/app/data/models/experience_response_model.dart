class ExperienceResponseModel {
  final String? pharmacyName;
  final String? jobTitle;
  final String? startDate;
  final String? endDate;
  final bool? isCurrent;

  ExperienceResponseModel({
    required this.pharmacyName,
    required this.jobTitle,
    required this.startDate,
    required this.endDate,
    required this.isCurrent,
  });

  factory ExperienceResponseModel.fromJson(Map<String, dynamic>? json) {
    return ExperienceResponseModel(
      pharmacyName: json?['pharmacyName'] ?? '',
      jobTitle: json?['jobTitle'] ?? '',
      startDate: json?['startDate'],
      endDate: json?['endDate'],
      isCurrent: json?['isCurrent'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pharmacyName': pharmacyName,
      'jobTitle': jobTitle,
      'startDate': (startDate == null || startDate!.isEmpty) ? null : startDate,
      'endDate': (endDate == null || endDate!.isEmpty) ? null : endDate,
      'isCurrent': isCurrent,
    };
  }

  static List<Map<String, dynamic>> workExperienceListToJson(
    List<ExperienceResponseModel> list,
  ) {
    return list.map((e) => e.toJson()).toList();
  }
}
