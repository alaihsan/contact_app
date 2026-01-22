class Contact {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final String? email;
  final String? company;
  final String? photoPath;
  final List<int>? photoBytes;

  Contact({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    this.email,
    this.company,
    this.photoPath,
    this.photoBytes,
  });

  // Helper untuk mendapatkan inisial (misal: Miftah Firdaus -> MF)
  String get initials {
    String first = firstName.isNotEmpty ? firstName[0] : '';
    String last = lastName.isNotEmpty ? lastName[0] : '';
    return (first + last).toUpperCase();
  }

  // Helper untuk nama lengkap
  String get fullName => '$firstName $lastName';
}