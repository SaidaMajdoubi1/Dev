// ignore: unused_import
import 'dart:convert';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

import '../models/student_model.dart';
import '../models/log_model.dart';

class AppwriteService {
  final Client client = Client()
    ..setEndpoint('https://fra.cloud.appwrite.io/v1')
    ..setProject('68c95ac60016a7737428')
    ..setSelfSigned(status: true); // إذا كنت على localhost

  late final Account account;
  late final Databases database;

  final String databaseId = '68c95df000081e0858ab';
  final String studentsCollectionId = 'students';
  final String logsCollectionId = 'log';

  AppwriteService() {
    account = Account(client);
    database = Databases(client);
  }

  // ------------------------ Auth ------------------------

  Future<void> login(String email, String password) async {
    await account.createEmailPasswordSession(email: email, password: password);
  }

  Future<void> logout() async {
    await account.deleteSessions();
  }

  Future<models.User?> getCurrentUser() async {
    try {
      return await account.get();
    } catch (e) {
      return null;
    }
  }

  // ------------------------ Students ------------------------

  Future<StudentModel> getStudentByQRCode(String qrCode) async {
    try {
      final result = await database.listDocuments(
        databaseId: databaseId,
        collectionId: studentsCollectionId,
        queries: [
          Query.equal('qrCode', qrCode),
        ],
      );

      if (result.documents.isEmpty) {
        throw Exception("لا يوجد طالب بهذا QR Code");
      }

      final doc = result.documents.first;
      return StudentModel.fromMap(doc.data);
    } catch (e) {
      throw Exception("خطأ أثناء جلب الطالب: $e");
    }
  }

  // ------------------------ Logs ------------------------

  Future<void> createLog(LogModel log) async {
    try {
      await database.createDocument(
        databaseId: databaseId,
        collectionId: logsCollectionId,
        documentId: 'unique()',
        data: log.toMap(),
      );
    } catch (e) {
      throw Exception("خطأ أثناء إنشاء السجل: $e");
    }
  }

  Future<List<LogModel>> getAllLogs() async {
    try {
      final result = await database.listDocuments(
        databaseId: databaseId,
        collectionId: logsCollectionId,
        queries: [
          Query.orderDesc("\$createdAt"),
        ],
      );

      return result.documents.map((doc) => LogModel.fromMap(doc.data)).toList();
    } catch (e) {
      throw Exception("خطأ أثناء تحميل السجلات: $e");
    }
  }

  // ------------------------ Import CSV ------------------------

  Future<void> importStudentsFromCSV(String assetPath) async {
    try {
      final csvString = await rootBundle.loadString(assetPath);
      List<List<dynamic>> csvTable = const CsvToListConverter().convert(csvString);
      List<String> headers = csvTable[0].map((e) => e.toString()).toList();

      for (var i = 1; i < csvTable.length; i++) {
        final row = csvTable[i];

        Map<String, dynamic> studentData = {};
        for (var j = 0; j < headers.length; j++) {
          studentData[headers[j]] = row[j].toString();
        }

        await database.createDocument(
          databaseId: databaseId,
          collectionId: studentsCollectionId,
          documentId: 'unique()',
          data: {
            'firstname': studentData['prenom'] ?? '',
            'lastname': studentData['nom'] ?? '',
            'class': studentData['classe'] ?? '',
            'rigeme': studentData['regime'] ?? '',
            'qrCode': studentData['qrCode'] ?? '',
            'autorise': false,
          },
        );
      }

      print("✅ تم استيراد الطلاب من ملف CSV بنجاح!");
    } catch (e) {
      print("❌ خطأ أثناء استيراد الطلاب من CSV: $e");
      rethrow;
    }
  }
}
