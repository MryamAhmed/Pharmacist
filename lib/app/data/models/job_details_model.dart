class JobDetailsModel {
  String? id;
  String? position;
  String? state;
  double? hourRate;
  String? workplaceType;
  String? jobType;
  int? experience;
  double? bonus;
  String? description;
  String? salaryType;
  String? jobTitle;
  String? requirements;
  String? qualification;
  String? facilities;
  bool? isSaved;
  JobDetailsModel({
    this.id,
    this.position,
    this.state,
    this.hourRate,
    this.workplaceType,
    this.jobType,
    this.experience,
    this.bonus,
    this.description,
    this.salaryType,
    this.jobTitle,
    this.requirements,
    this.qualification,
    this.facilities,
    this.isSaved,
  });

  JobDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    position = json['position'];
    state = json['state'];
    hourRate = json['hourRate']?.toDouble();
    workplaceType = json['workplaceType'];
    jobType = json['jobType'];
    experience = json['experience'];
    bonus = json['bonus']?.toDouble();
    description = json['description'];
    salaryType = json['salaryType'];
    jobTitle = json['jobTitle'];
    requirements = json['requirements'];
    qualification = json['qualification'];
    facilities = json['facilities'];
    isSaved = json['isSaved'];
  }
}
