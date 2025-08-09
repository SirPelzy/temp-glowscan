class User {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? profileImageUrl; // Assuming backend might provide this

  User({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.profileImageUrl,
  });

  // A helper to get the full name
  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  // Factory constructor to create a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      // Use a placeholder if the profile image is null
      profileImageUrl: json['profileImageUrl'] ??
          'https://placehold.co/128x128/EAA6C3/ffffff?text=${json['firstName']?[0] ?? 'G'}',
    );
  }
}
