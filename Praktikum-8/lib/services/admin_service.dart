import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/admin.dart';

class AdminService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users';

  List<Admin> _fallbackAdmins() => [
        Admin(id: 1, name: 'Admin Akademik', email: 'akademik@kampus.ac.id', department: 'Akademik'),
        Admin(id: 2, name: 'Admin Keuangan', email: 'keuangan@kampus.ac.id', department: 'Keuangan'),
        Admin(id: 3, name: 'Admin Laboratorium', email: 'lab@kampus.ac.id', department: 'Lab Komputer'),
        Admin(id: 4, name: 'Admin Kemahasiswaan', email: 'kemahasiswaan@kampus.ac.id', department: 'Kemahasiswaan'),
      ];

  Future<List<Admin>> getAdmins() async {
    try {
      final response = await http.get(Uri.parse(baseUrl)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.take(5).map((json) => Admin.fromJson(json)).toList();
      }
    } catch (_) {}
    return _fallbackAdmins();
  }

  Future<Admin> getAdmin(int id) async {
    try {
      final targetId = id > 10 ? (id % 10 == 0 ? 1 : id % 10) : id;
      final response = await http.get(Uri.parse('$baseUrl/$targetId')).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        data['id'] = id;
        return Admin.fromJson(data);
      }
    } catch (_) {}
    return Admin(id: id, name: 'Admin ID $id', email: 'admin$id@kampus.ac.id', department: 'IT & Sistem Informasi');
  }

  Future<bool> deleteAdmin(int id) async {
    try {
      final targetId = id > 10 ? 1 : id;
      final response = await http.delete(Uri.parse('$baseUrl/$targetId')).timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return true;
    }
  }
}
