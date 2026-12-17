class DoctorRequestModel {
  final int? nationality;
  final String? profilePicture;
  final String dateOfBirth;
  final int gender;
  final String idNumber;
  final String phoneNumber;
  final String? city;
  final String? preferredWorkArea;
  final List<String> languages;
  final String? userName;
  final int? yearsOfExperience;

  DoctorRequestModel({
    required this.nationality,
    required this.profilePicture,
    required this.dateOfBirth,
    required this.gender,
    required this.idNumber,
    required this.phoneNumber,
    required this.city,
    required this.preferredWorkArea,
    required this.languages,
    required this.userName,
    this.yearsOfExperience,
  });

  Map<String, dynamic> toJson() {
    return {
      "nationality": nationality,
      "profilePicture": profilePicture,
      "dateOfBirth": dateOfBirth,
      "gender": gender,
      "idNumber": idNumber,
      "phoneNumber": phoneNumber,
      "city": city,
      "preferredWorkArea": preferredWorkArea,
      "languages": languages,
      "username": userName,
      if (yearsOfExperience != null) "yearsOfExperience": yearsOfExperience,
    };
  }

  factory DoctorRequestModel.fromJson(Map<String, dynamic> json) {
    return DoctorRequestModel(
      nationality: json["nationality"],
      profilePicture: json["profilePicture"],
      dateOfBirth: json["dateOfBirth"],
      gender: json["gender"],
      idNumber: json["idNumber"],
      phoneNumber: json["phoneNumber"],
      city: json["city"].toString(),
      preferredWorkArea: json["preferredWorkArea"].toString(),
      languages: List<String>.from(json["languages"] ?? []),
      userName: json["username"],
      yearsOfExperience: json["yearsOfExperience"],
    );
  }
}
