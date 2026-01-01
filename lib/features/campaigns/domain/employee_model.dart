class Employee {
  final String id;
  final String name;
  final String role;
  final String location;
  final String? avatarUrl;
  final String? address;
  final String? bio;
  final List<String>? skills;

  Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.location,
    this.avatarUrl,
    this.address,
    this.bio,
    this.skills,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      role: json['role'] ?? 'موظف',
      location: json['location'] ?? 'غير محدد',
      avatarUrl: json['profile_image'] ?? json['avatar_url'],
      address: json['address'],
      bio: json['bio'],
      skills: json['skills'] != null ? List<String>.from(json['skills']) : null,
    );
  }
}
