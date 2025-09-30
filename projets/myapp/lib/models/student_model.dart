class StudentModel {
  final String id;
  final String firstname;
  final String lastname;
  final String className;
  final bool autorise;
  final String rigeme;
  final String createdAt;
  final String qrCode;  // <-- Champ QR code en String

  StudentModel({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.className,
    required this.autorise,
    required this.rigeme,
    required this.createdAt,
    required this.qrCode,
  });

  factory StudentModel.fromMap(Map<String, dynamic> data) {
    return StudentModel(
      id: data['\$id'] ?? '',
      firstname: data['firstname'] ?? '',
      lastname: data['lastname'] ?? '',
      className: data['class'] ?? '',
      autorise: data['autorise'] ?? false,
      rigeme: data['rigeme'] ?? '',
      createdAt: data['\$createdAt'] ?? '',
      qrCode: data['qrCode'] ?? '',  // <-- lire qrCode comme String
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'class': className,
      'autorise': autorise,
      'rigeme': rigeme,
      'qrCode': qrCode,  // <-- envoyer qrCode comme String
    };
  }
}
