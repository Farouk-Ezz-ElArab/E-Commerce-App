class RegisterRequestDto {
  String? email;
  String? password;
  String? rePassword;
  String? name;
  String? phone;

  RegisterRequestDto({
    required this.email,
    required this.password,
    required this.rePassword,
    required this.name,
    required this.phone,
  });
}
