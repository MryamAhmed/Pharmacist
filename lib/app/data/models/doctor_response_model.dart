class DoctorResponseModel {
  final String? nationality;
  final int? nationalityId;
  final String? profilePicture;
  final String? dateOfBirth;
  final String? gender;
  final String? idNumber;
  final String? phoneNumber;
  final String? city;
  final int? cityId;
  final String? preferredWorkArea;
  final int? preferredWorkAreaId;
  final List<String> languages;
  final String? userName;
  final int? yearsOfExperience;

  DoctorResponseModel({
    required this.nationality,
    required this.nationalityId,
    required this.profilePicture,
    required this.dateOfBirth,
    required this.gender,
    required this.idNumber,
    required this.phoneNumber,
    required this.city,
    required this.cityId,
    required this.preferredWorkArea,
    required this.preferredWorkAreaId,
    required this.languages,
    required this.userName,
    this.yearsOfExperience,
  });

  Map<String, dynamic> toJson() {
    return {
      "nationality": nationality,
      "nationalityId": nationalityId,
      "profilePicture": profilePicture,
      "dateOfBirth": dateOfBirth,
      "gender": gender,
      "idNumber": idNumber,
      "phoneNumber": phoneNumber,
      "city": city,
      "cityId": cityId,
      "preferredWorkArea": preferredWorkArea,
      "preferredWorkAreaId": preferredWorkAreaId,
      "languages": languages,
      "username": userName,
      "yearsOfExperience": yearsOfExperience,
    };
  }

  factory DoctorResponseModel.fromJson(Map<String, dynamic>? json) {
    return DoctorResponseModel(
      nationality: json?["nationality"],
      nationalityId: json?["nationalityId"],
      profilePicture: json?["profilePicture"],
      dateOfBirth: json?["dateOfBirth"],
      gender: json?["gender"],
      idNumber: json?["idNumber"],
      phoneNumber: json?["phoneNumber"],
      city: json?["city"],
      cityId: json?["cityId"],
      preferredWorkArea: json?["preferredWorkArea"],
      preferredWorkAreaId: json?["preferredWorkAreaId"],
      languages: List<String>.from(json?["languages"] ?? []),
      userName: json?["username"],
      yearsOfExperience: int.tryParse(
        json?["yearsOfExperience"]?.toString() ?? "",
      ),
    );
  }
}
