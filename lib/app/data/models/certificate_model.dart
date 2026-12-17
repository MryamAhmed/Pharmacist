class CertificateModel {
  final String? id;
  final String? name;
  final String? file;
  final String? date;

  CertificateModel({
    required this.id,
    required this.name,
    required this.file,
    required this.date,
  });

  factory CertificateModel.fromJson(Map<String, dynamic>? json) {
    return CertificateModel(
      id: json?['id'],
      name: json?['name'],
      file: json?['filePath'],
      date: json?['issueDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'filePath': file, 'issueDate': date};
  }

  static List<Map<String, dynamic>> certificateListToJson(
    List<CertificateModel> list,
  ) {
    return list.map((e) => e.toJson()).toList();
  }
}
