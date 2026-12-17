class LoginData {
  String? token;
  String? username;
  String? email;
  String? roles;
  String? expiresOn;

  LoginData({
    this.token,
    this.username,
    this.email,
    this.roles,
    this.expiresOn,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      roles: json['roles'] as String?,
      expiresOn: json['expiresOn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'username': username,
      'email': email,
      'roles': roles,
      'expiresOn': expiresOn,
    };
  }
}
