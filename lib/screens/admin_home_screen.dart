import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'departments_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      try {
        final user = jsonDecode(userJson) as Map<String, dynamic>;
        if (mounted) {
          setState(() => _userName = user['full_name'] ?? '');
        }
      } catch (_) {}
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('لوحة الأدمن'),
          backgroundColor: const Color(0xFF1A237E),
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _logout,
              tooltip: 'تسجيل خروج',
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: Color(0xFF1A237E)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.account_balance, color: Colors.white, size: 48),
                    const SizedBox(height: 8),
                    const Text('ديوان محافظة ميسان', style: TextStyle(color: Colors.white, fontSize: 18)),
                    Text(
                      _userName.isEmpty ? 'لوحة الأدمن' : 'أهلاً $_userName',
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.business),
                title: const Text('الأقسام'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const DepartmentsScreen()));
                },
              ),
              const ListTile(
                leading: Icon(Icons.group),
                title: Text('الشعب'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.layers),
                title: Text('الوحدات'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.person),
                title: Text('الموظفون'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.link),
                title: Text('المواقع'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.admin_panel_settings),
                title: Text('الأدمن'),
                enabled: false,
              ),
              const Divider(),
              const ListTile(
                leading: Icon(Icons.backup),
                title: Text('النسخ الاحتياطي'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.restore),
                title: Text('استعادة'),
                enabled: false,
              ),
              const ListTile(
                leading: Icon(Icons.settings),
                title: Text('الإعدادات'),
                enabled: false,
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('تسجيل خروج'),
                onTap: () {
                  Navigator.pop(context);
                  _logout();
                },
              ),
            ],
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.dashboard, size: 80, color: Color(0xFF1A237E)),
                const SizedBox(height: 16),
                Text(
                  _userName.isEmpty ? 'مرحباً بك في لوحة الأدمن' : 'مرحباً $_userName',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('اختر من القائمة الجانبية للبدء', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
