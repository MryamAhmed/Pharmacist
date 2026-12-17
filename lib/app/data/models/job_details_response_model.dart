import 'package:job_finder/app/data/models/pharmacy_details_model.dart';

import 'job_details_model.dart';

class JobDetailsResponseModel {
  JobDetailsModel? job;
  PharmacyDetailsModel? pharmacy;

  JobDetailsResponseModel({this.job, this.pharmacy});

  JobDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    job = json['job'] != null ? JobDetailsModel.fromJson(json['job']) : null;
    pharmacy = json['pharmacy'] != null
        ? PharmacyDetailsModel.fromJson(json['pharmacy'])
        : null;
  }
}
