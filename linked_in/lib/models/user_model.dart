class UserModel {
  final String id;
  final String name;
  final String headline;
  final String bio;
  final String profileImageUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.headline,
    required this.bio,
    required this.profileImageUrl,
  });

  UserModel copyWith({
    String? name,
    String? headline,
    String? bio,
    String? profileImageUrl,
  }) {
    return UserModel(
      id: this.id,
      name: name ?? this.name,
      headline: headline ?? this.headline,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}
