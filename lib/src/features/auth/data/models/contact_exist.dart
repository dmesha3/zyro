// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ContactExist {
  final String contact;
  ContactExist({
    required this.contact,
  });

  

  ContactExist copyWith({
    String? contact,
  }) {
    return ContactExist(
      contact: contact ?? this.contact,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contact': contact,
    };
  }

  factory ContactExist.fromMap(Map<String, dynamic> map) {
    return ContactExist(
      contact: map['contact'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ContactExist.fromJson(String source) => ContactExist.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'ContactExist(contact: $contact)';

  @override
  bool operator ==(covariant ContactExist other) {
    if (identical(this, other)) return true;
  
    return 
      other.contact == contact;
  }

  @override
  int get hashCode => contact.hashCode;
}
