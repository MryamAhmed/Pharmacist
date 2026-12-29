import 'package:job_finder/app/data/models/rating_model.dart';

class PharmacyDetailsModel {
  String? employeeSize;
  String? pharmacyName;
  String? pharmacyPicture;
  int? cityId;
  String? cityName;
  String? about;
  String? industry;
  String? headOffice;
  String? since;
  List<String>? gallrey;
  String? type;
  String? website;
  String? specialization;
  List<RatingModel>? ratings;

  PharmacyDetailsModel({
    this.employeeSize,
    this.pharmacyName,
    this.pharmacyPicture,
    this.cityId,
    this.cityName,
    this.about,
    this.industry,
    this.headOffice,
    this.since,
    this.gallrey,
    this.type,
    this.website,
    this.specialization,
    this.ratings,
  });

  PharmacyDetailsModel.fromJson(Map<String, dynamic> json) {
    employeeSize = json['employeeSize'];
    pharmacyName = json['pharmacyName'];
    pharmacyPicture = json['pharmacyPicture'];
    cityId = json['cityId'];
    cityName = json['cityName'];
    about = json['about'];
    industry = json['industry'];
    headOffice = json['headOffice'];
    since = json['since'];
    type = json['type'];
    website = json['website'];
    specialization = json['specialization'];
    // The backend key is not confirmed (see L-2 in docs/qa_report.md), so both
    // spellings are read.
    final images = json['gallery'] ?? json['gallrey'];
    if (images is List) gallrey = images.whereType<String>().toList();
    if (json['ratings'] != null) {
      ratings = <RatingModel>[];
      json['ratings'].forEach((v) {
        ratings!.add(RatingModel.fromJson(v));
      });
    }
  }
}
