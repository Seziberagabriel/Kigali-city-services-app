class UserProfile {
  final String uid;
  final String email;
  final String displayName;
  final bool emailVerified;

  UserProfile({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.emailVerified,
  });

  factory UserProfile.fromMap(Map<String, dynamic> data) {
    return UserProfile(
      uid: data['uid'] ?? '',
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      emailVerified: data['emailVerified'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'emailVerified': emailVerified,
    };
  }
}
