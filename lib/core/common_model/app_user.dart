class AppUser {
  final String name;
  final String phone;
  final String address;
  final String email;
  final String uid;

  AppUser(this.name, this.phone, this.address, this.email, this.uid);

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "phone": phone,
      "address": address,
      "email": email,
      "uid": uid,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      map['name'] ?? '',
      map['phone'] ?? '',
      map['address'] ?? '',
      map['email'] ?? '',
      map['uid'] ?? '',
    );
  }
}
