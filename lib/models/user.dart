class UserModel{
  int? id;
  String name;
  String email;
  String? password;
  String phone_number;
 
 
  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone_number,
   
  });

  // Convert JSON to Task Model
factory UserModel.fromJson(Map<String, dynamic> json) {
return UserModel(
id: json['id'],
name: json['name'],
email: json['email'],
password: json['password'],
phone_number: json['phone_number']);
}
// Convert Task Model to Json
Map<String, dynamic> toJson() {
return {
  'id': id, 
  'name': name,
   'email': email, 
   'password': password, 
   'phone_number': phone_number};

}
}