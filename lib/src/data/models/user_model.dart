import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required int id,
    required String name,
    required String username,
    required String email,
    required String phone,
    required String website,
    required String companyName,
  }) : super(
    id: id,
    name: name,
    username: username,
    email: email,
    phone: phone,
    website: website,
    companyName: companyName,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"],
      username: json["username"],
      email: json["email"],
      phone: json["phone"],
      website: json["website"],
      companyName: json["company"]["name"],
    );
  }
}