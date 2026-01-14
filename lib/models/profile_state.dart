class ProfileState {
  final String firstName;
  final String lastName;
  final String email;    
  final String avatarPath;
  final String phoneNumber;
  final String address;

  const ProfileState({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.avatarPath, 
    required this.address,
    required this.phoneNumber,
  });

   String get fullName => '$firstName $lastName';

  ProfileState copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? avatarPath,
    String? address,
    String? phoneNumber,
  }) {
    return ProfileState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      avatarPath: avatarPath ?? this.avatarPath, 
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
