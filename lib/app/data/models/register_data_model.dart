class RegisterDataModel {
  final String email;
  final String fullName;
  final String password;
  final int role;
  RegisterDataModel({
    required this.email,
    required this.fullName,
    required this.password,
    this.role = 0,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['fullName'] = fullName;
    data['password'] = password;
    data['role'] = role;
    return data;
  }
}
