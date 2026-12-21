class NotificationModel {
  final String id;
  final String title;
  final String body;
  final bool isRead;
  final String? referenceId;
  final String? createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.isRead,
    this.referenceId,
    this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      isRead: json['isRead'] ?? false,
      // The backend spells this key "refernceId".
      referenceId: (json['refernceId'] ?? json['referenceId'])?.toString(),
      createdAt: json['createdAt'],
    );
  }
}

class NotificationsList {
  final List<NotificationModel> data;

  NotificationsList({required this.data});

  factory NotificationsList.fromJson(List<dynamic>? json) {
    return NotificationsList(
      data: (json ?? [])
          .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
