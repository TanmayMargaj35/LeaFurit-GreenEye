class UserProfile {
  final String name;
  final String email;
  final String farmLocation;
  final List<String> crops;
  final DateTime createdAt;

  UserProfile({
    required this.name,
    required this.email,
    required this.farmLocation,
    required this.crops,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'farmLocation': farmLocation,
      'crops': crops,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      email: json['email'],
      farmLocation: json['farmLocation'],
      crops: List<String>.from(json['crops']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
