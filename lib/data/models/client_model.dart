class Client {
  String name;
  String email;
  String phone;

  Client({
    required this.name,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
      };

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        name: json['name'],
        email: json['email'],
        phone: json['phone'],
      );
}