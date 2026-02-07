class UserModel {
  final String name, email;
  final String? image, visa, password, token, address;

  UserModel({
    required this.name,
    required this.email,
    this.image,
    this.visa,
    this.password,
    this.token,
    this.address,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      email: json["email"],
      image: json["image"],
      token: json["token"],
      password: json["password"],
      address: json["address"],
      visa: json["Visa"],
    );
  }
}
