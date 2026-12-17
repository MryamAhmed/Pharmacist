class JobFilterRequest {
  final int? cityId;
  final int? categoryId;
  final int? minHourRate;
  final int? maxHourRate;
  final List<int>? workplaceType;
  final List<int>? jobType;
  final int? positionLevel;
  final int? experience;

  JobFilterRequest({
    this.cityId,
    this.categoryId,
    this.minHourRate,
    this.maxHourRate,
    this.workplaceType,
    this.jobType,
    this.positionLevel,
    this.experience,
  });

  Map<String, dynamic> toJson() {
    return {
      "cityId": cityId,
      "categoryId": categoryId,
      "minHourRate": minHourRate,
      "maxHourRate": maxHourRate,
      "workplaceType": workplaceType,
      "jobType": jobType,
      "positionLevel": positionLevel,
      "experience": experience,
    };
  }
}
