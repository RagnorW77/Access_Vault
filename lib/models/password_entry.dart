class PasswordEntry {
  String id;
  String serviceName;
  String username;
  String password;
  DateTime lastModified;

  PasswordEntry({
    required this.id,
    required this.serviceName,
    required this.username,
    required this.password,
    required this.lastModified,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceName': serviceName,
      'username': username,
      'password': password,
      'lastModified': lastModified.toIso8601String(),
    };
  }

  factory PasswordEntry.fromJson(Map<String, dynamic> json) {
    return PasswordEntry(
      id: json['id'],
      serviceName: json['serviceName'],
      username: json['username'],
      password: json['password'],
      lastModified: DateTime.parse(json['lastModified']),
    );
  }
}
