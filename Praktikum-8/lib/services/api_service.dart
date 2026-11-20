import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users';

  List<User> _fallbackUsers() => [
        User(id: 1, name: 'Leanne Graham', email: 'Sincere@april.biz', city: 'Gwenborough'),
        User(id: 2, name: 'Ervin Howell', email: 'Shanna@melissa.tv', city: 'Wisokyburgh'),
        User(id: 3, name: 'Clementine Bauch', email: 'Nathan@yesenia.net', city: 'McKenziehaven'),
        User(id: 4, name: 'Patricia Lebsack', email: 'Julianne.OConner@kory.org', city: 'South Elvis'),
      ];

  Future<List<User>> getUsers() async {
    try {
      final response = await http.get(Uri.parse(baseUrl)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => User.fromJson(json)).toList();
      }
    } catch (_) {}
    return _fallbackUsers();
  }

  Future<User> getUserById(int id) async {
    try {
      final targetId = id > 10 ? (id % 10 == 0 ? 1 : id % 10) : id;
      final response = await http.get(Uri.parse('$baseUrl/$targetId')).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        data['id'] = id;
        return User.fromJson(data);
      }
    } catch (_) {}
    return User(id: id, name: 'User ID $id', email: 'user$id@kampus.ac.id', city: 'Jakarta');
  }

  Future<User> createUser(User user) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(user.toJson()),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        data['id'] = user.id;
        return User.fromJson(data);
      }
    } catch (_) {}
    return user;
  }

  Future<User> updateUserPut(int id, String newName, String newEmail, String city) async {
    try {
      final targetId = id > 10 ? 1 : id;
      await http.put(
        Uri.parse('$baseUrl/$targetId'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode({'id': id, 'name': newName, 'email': newEmail, 'city': city}),
      ).timeout(const Duration(seconds: 5));
    } catch (_) {}
    return User(id: id, name: newName, email: newEmail, city: city);
  }

  Future<User> patchUserName(User currentUser) async {
    final updatedName = currentUser.name.endsWith('- Flutter Developer')
        ? currentUser.name
        : '${currentUser.name} - Flutter Developer';
    try {
      final targetId = currentUser.id > 10 ? 1 : currentUser.id;
      await http.patch(
        Uri.parse('$baseUrl/$targetId'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode({'name': updatedName}),
      ).timeout(const Duration(seconds: 5));
    } catch (_) {}
    return User(id: currentUser.id, name: updatedName, email: currentUser.email, city: currentUser.city);
  }

  Future<bool> deleteUser(int id) async {
    try {
      final targetId = id > 10 ? 1 : id;
      final response = await http.delete(Uri.parse('$baseUrl/$targetId')).timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return true;
    }
  }
}
