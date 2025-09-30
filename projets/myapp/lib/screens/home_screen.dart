import 'package:flutter/material.dart';
import '../services/appwrite_service.dart'; // Vérifie le chemin

class HomeScreen extends StatelessWidget {
  final AppwriteService _auth = AppwriteService();

  HomeScreen({super.key});

  void _logout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Déconnexion"),
        content: Text("Voulez-vous vraiment vous déconnecter ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text("Annuler")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text("Oui")),
        ],
      ),
    );

    if (shouldLogout == true) {
      try {
        await _auth.logout();
        Navigator.pushReplacementNamed(context, '/auth');
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur lors de la déconnexion.")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo.png'),
        ),
        title: Text("Accueil"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: "Déconnexion",
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ElevatedButton.icon(
            icon: Icon(Icons.qr_code_scanner),
            label: Text("Scanner le QR code"),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              textStyle: TextStyle(fontSize: 18),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/scan');
            },
          ),
        ),
      ),
    );
  }
}
