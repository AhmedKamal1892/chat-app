class ChatUser {
  String iud;
  String email;
  String name;
  String photoUrl;
  ChatUser({
    required this.iud,
    required this.email,
    required this.name,
    required this.photoUrl,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'iud': iud});
    result.addAll({'email': email});
    result.addAll({'name': name});
    result.addAll({'photoUrl': photoUrl});

    return result;
  }

  factory ChatUser.fromMap(Map<String, dynamic> map) {
    return ChatUser(
      iud: map['iud'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
    );
  }
}
