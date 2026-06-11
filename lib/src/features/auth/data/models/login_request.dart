// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class LoginRequest {
  final String contact;
  final String password;
  LoginRequest({
    required this.contact,
    required this.password,
  });

  LoginRequest copyWith({
    String? contact,
    String? password,
  }) {
    return LoginRequest(
      contact: contact ?? this.contact,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contact': contact,
      'password': password,
    };
  }

  factory LoginRequest.fromMap(Map<String, dynamic> map) {
    return LoginRequest(
      contact: map['contact'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginRequest.fromJson(String source) => LoginRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'LoginRequest(contact: $contact, password: $password)';

  @override
  bool operator ==(covariant LoginRequest other) {
    if (identical(this, other)) return true;
  
    return 
      other.contact == contact &&
      other.password == password;
  }

  @override
  int get hashCode => contact.hashCode ^ password.hashCode;
}
