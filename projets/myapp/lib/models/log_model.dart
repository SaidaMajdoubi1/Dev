class LogModel {
  final String id;
  final String firstname;
  final String lastname;
  final String date;
  final String agent;
  final String createdAt;
  final String updatedAt;

  LogModel({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.date,
    required this.agent,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Création d'un modèle à partir des données Appwrite
  factory LogModel.fromMap(Map<String, dynamic> data) {
    return LogModel(
      id: data['\$id'] ?? '',
      firstname: data['firstname'] ?? '',
      lastname: data['lastname'] ?? '',
      date: data['date'] ?? '',
      agent: data['agent'] ?? '',
      createdAt: data['\$createdAt'] ?? '',
      updatedAt: data['\$updatedAt'] ?? '',
    );
  }

  /// Conversion vers Map pour enregistrement (Appwrite createDocument)
  Map<String, dynamic> toMap() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'date': date,
      'agent': agent,
    };
  }
}
