import 'package:flutter/material.dart';
import 'models/user.dart';
import 'models/admin.dart';
import 'services/api_service.dart';
import 'services/admin_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum 8 - User & Admin',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // GANTI 345 DENGAN 3 DIGIT TERAKHIR NIM KAMU
  static const int nimLastThreeDigits = 63;
  int get userIdNim => 1000 + nimLastThreeDigits;
  int get adminIdNim => 2000 + nimLastThreeDigits;

  final ApiService _apiService = ApiService();
  final AdminService _adminService = AdminService();

  List<User> _users = [];
  List<Admin> _admins = [];
  bool _isLoading = true;
  String _statusLog = 'Siap menjalankan operasi API.';

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() => _isLoading = true);
    try {
      final fetchedUsers = await _apiService.getUsers();
      final fetchedAdmins = await _adminService.getAdmins();

      final nimUser = User(
        id: userIdNim,
        name: 'Virgi Alfarizky',
        email: 'virgi.user@kampus.ac.id',
        city: 'Jakarta',
      );
      final nimAdmin = Admin(
        id: adminIdNim,
        name: 'Admin Virgi Alfarizky',
        email: 'virgi.admin@kampus.ac.id',
        department: 'Pengembangan Mobile (KH001)',
      );

      setState(() {
        _users = [nimUser, ...fetchedUsers.take(4)];
        _admins = [nimAdmin, ...fetchedAdmins.take(4)];
        _isLoading = false;
        _statusLog = 'GET Berhasil: ${_users.length} User & ${_admins.length} Admin dimuat.';
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _statusLog = 'Error: $e';
      });
    }
  }

  void _showSnack(String message) {
    setState(() => _statusLog = message);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _handlePostUser() async {
    final newUser = User(
      id: userIdNim,
      name: 'Virgi Alfarizky (Baru)',
      email: 'virgi.baru@kampus.ac.id',
      city: 'Jakarta',
    );
    final created = await _apiService.createUser(newUser);
    setState(() {
      _users.removeWhere((u) => u.id == userIdNim);
      _users.insert(0, created);
    });
    _showSnack('POST User ID ${created.id} berhasil ditambahkan.');
  }

  Future<void> _handlePutUser(User user) async {
    final updated = await _apiService.updateUserPut(
      user.id,
      'Virgi Alfarizky (Updated)',
      'virgi.updated@kampus.ac.id',
      user.city,
    );
    setState(() {
      final idx = _users.indexWhere((u) => u.id == user.id);
      if (idx != -1) _users[idx] = updated;
    });
    _showSnack('PUT User ID ${user.id}: nama & email diperbarui.');
  }

  Future<void> _handlePatchUser(User user) async {
    final patched = await _apiService.patchUserName(user);
    setState(() {
      final idx = _users.indexWhere((u) => u.id == user.id);
      if (idx != -1) _users[idx] = patched;
    });
    _showSnack('PATCH User ID ${user.id}: menjadi "${patched.name}"');
  }

  Future<void> _handleDeleteUser(int id) async {
    final success = await _apiService.deleteUser(id);
    if (success) {
      setState(() => _users.removeWhere((u) => u.id == id));
      _showSnack('DELETE User ID $id berhasil dihapus.');
    }
  }

  Future<void> _handleDeleteAdmin(int id) async {
    final success = await _adminService.deleteAdmin(id);
    if (success) {
      setState(() => _admins.removeWhere((a) => a.id == id));
      _showSnack('DELETE Admin ID $id berhasil dihapus.');
    }
  }

  Future<void> _showUserDetail(User user) async {
    final detail = await _apiService.getUserById(user.id);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Detail User (ID: ${user.id})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${user.name}'),
            Text('Email: ${user.email}'),
            Text('Kota: ${user.city}'),
            const Divider(),
            Text('Verifikasi GET ID: ${detail.id}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup')),
        ],
      ),
    );
  }

  Future<void> _showAdminDetail(Admin admin) async {
    final detail = await _adminService.getAdmin(admin.id);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Detail Admin (ID: ${admin.id})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${admin.name}'),
            Text('Email: ${admin.email}'),
            Text('Departemen: ${admin.department}'),
            const Divider(),
            Text('Verifikasi getAdmin(${detail.id}) sukses', style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Prak 8 - N=$nimLastThreeDigits (U:$userIdNim | A:$adminIdNim)'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.person), text: 'Daftar User'),
              Tab(icon: Icon(Icons.admin_panel_settings), text: 'Daftar Admin'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Muat Ulang GET',
              onPressed: _loadInitialData,
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.indigo.shade50,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                _statusLog,
                style: TextStyle(fontSize: 12, color: Colors.indigo.shade900),
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : TabBarView(
                      children: [
                        _buildUserTab(),
                        _buildAdminTab(),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton.icon(
            onPressed: _handlePostUser,
            icon: const Icon(Icons.add),
            label: Text('POST User NIM ($userIdNim)'),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _users.length,
            itemBuilder: (context, index) {
              final user = _users[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  onTap: () => _showUserDetail(user),
                  leading: CircleAvatar(child: Text('${user.id}')),
                  title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${user.email}\nKota: ${user.city}'),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'detail') _showUserDetail(user);
                      if (value == 'put') _handlePutUser(user);
                      if (value == 'patch') _handlePatchUser(user);
                      if (value == 'delete') _handleDeleteUser(user.id);
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'detail', child: Text('Detail (GET ID)')),
                      PopupMenuItem(value: 'put', child: Text('Update Nama & Email (PUT)')),
                      PopupMenuItem(value: 'patch', child: Text('Tambah Flutter Dev (PATCH)')),
                      PopupMenuItem(value: 'delete', child: Text('Hapus User (DELETE)')),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAdminTab() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: _admins.length,
      itemBuilder: (context, index) {
        final admin = _admins[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            onTap: () => _showAdminDetail(admin),
            leading: CircleAvatar(
              backgroundColor: Colors.teal.shade100,
              child: Text('${admin.id}', style: const TextStyle(fontSize: 12)),
            ),
            title: Text(admin.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${admin.email}\nDept: ${admin.department}'),
            isThreeLine: true,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.info_outline, color: Colors.indigo),
                  tooltip: 'Detail Admin',
                  onPressed: () => _showAdminDetail(admin),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  tooltip: 'Hapus Admin',
                  onPressed: () => _handleDeleteAdmin(admin.id),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
