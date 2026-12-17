class PharmacyJobsList {
  List<PharmacyJobModel>? data;

  PharmacyJobsList({this.data});

  PharmacyJobsList.fromJson(List<dynamic>? json) {
    if (json != null) {
      data = <PharmacyJobModel>[];
      json.forEach((v) {
        data!.add(PharmacyJobModel.fromJson(v));
      });
    }
  }
}

class PharmacyJobModel {
  String? id;
  String? pharmacyPicture;
  String? jobTitle;
  String? cityName;
  double? overallRate;
  double? hourRate;
  int? experience;
  String? createdDateTime;
  bool? isSaved;

  PharmacyJobModel({
    this.id,
    this.pharmacyPicture,
    this.jobTitle,
    this.cityName,
    this.overallRate,
    this.hourRate,
    this.experience,
    this.createdDateTime,
    this.isSaved,
  });

  PharmacyJobModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pharmacyPicture = json['pharmacyPicture'];
    jobTitle = json['jobTitle'];
    cityName = json['cityName'];
    overallRate = json['overallRate']?.toDouble();
    hourRate = json['hourRate']?.toDouble();
    experience = json['experience'];
    createdDateTime = json['createdDateTime'];
    isSaved = json['isSaved'] ?? false;
  }
}
