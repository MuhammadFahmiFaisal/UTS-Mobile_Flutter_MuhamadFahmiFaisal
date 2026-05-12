class UserModel {
  final String name;
  final String email;
  final String phone;
  final String konsentrasi;
  final String nim;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.konsentrasi,
    required this.nim,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? konsentrasi,
    String? nim,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      konsentrasi: konsentrasi ?? this.konsentrasi,
      nim: nim ?? this.nim,
    );
  }
}
