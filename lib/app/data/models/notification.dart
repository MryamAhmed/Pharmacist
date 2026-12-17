class NotificationModel {
  final String title;
  final String description;
  final String? img;
  final String date;
  final bool read;

  NotificationModel({
    required this.title,
    required this.description,
    this.img,
    required this.date,
    required this.read,
  });
}
