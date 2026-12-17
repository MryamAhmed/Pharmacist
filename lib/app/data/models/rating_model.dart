class RatingModel {
  String? id;
  String? comment;
  String? profilePicture;
  double? rate;
  String? reviewerId;
  String? revieweeId;
  String? reviewerName;
  String? reviewerPosition;
  String? createdAt;

  RatingModel({
    this.id,
    this.comment,
    this.profilePicture,
    this.rate,
    this.reviewerId,
    this.revieweeId,
    this.reviewerName,
    this.reviewerPosition,
    this.createdAt,
  });

  RatingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    comment = json['comment'];
    profilePicture = json['profilePicture'];
    rate = json['rate']?.toDouble();
    reviewerId = json['reviewerId'];
    revieweeId = json['revieweeId'];
    createdAt = json['createdAt'];
    reviewerName = json['reviewerName'];
    reviewerPosition = json['reviewerPosition'];
  }
}
