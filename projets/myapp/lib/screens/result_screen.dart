import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/appwrite_service.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String? qrCode = ModalRoute.of(context)?.settings.arguments as String?;

    if (qrCode == null || qrCode.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Résultat du scan")),
        body: Center(child: Text("QR code invalide ou manquant.")),
      );
    }

    return FutureBuilder<StudentModel>(
      future: AppwriteService().getStudentByQRCode(qrCode),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(title: Text("Résultat du scan")),
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text("Résultat du scan")),
            body: Center(child: Text("Erreur : ${snapshot.error}")),
          );
        }

        if (!snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(title: Text("Résultat du scan")),
            body: Center(child: Text("Aucun élève trouvé pour ce QR code.")),
          );
        }

        final student = snapshot.data!;
        final isAuthorized = student.autorise;

        return Scaffold(
          appBar: AppBar(title: Text("Résultat du scan")),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    columnWidths: const {
                      0: IntrinsicColumnWidth(),
                      1: FlexColumnWidth(),
                    },
                    children: [
                      _buildRow("Identifiant :", student.id),
                      _buildRow("Nom complet :", "${student.firstname} ${student.lastname}"),
                      _buildRow("Classe :", student.className),
                      _buildRow("Régime :", student.rigeme),
                      _buildRow("Date de création :", student.createdAt),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: Text(
                      isAuthorized ? "AUTORISÉ" : "NON AUTORISÉ",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: isAuthorized ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.arrow_back),
                      label: Text("Retour à l'accueil"),
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/home',
                          (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  TableRow _buildRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(value),
        ),
      ],
    );
  }
}
