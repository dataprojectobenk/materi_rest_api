import 'package:flutter/material.dart';
import 'package:materi_rest_api/pages/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy profil pengguna sesuai response GET /auth/me
    const Map<String, dynamic> dummyUser = {
      'id': 1,
      'nama': 'Mahasiswa Demo',
      'email': 'mahasiswa@kantinkampus.test',
      'role': 'mahasiswa',
      'created_at': '2026-12-02T07:50:00Z',
    };

    // Data dummy status server sesuai response GET /health
    const Map<String, dynamic> dummyHealth = {
      'service': 'KantinKampus Practice API (Go + SQLite)',
      'version': '1.1.0',
      'time': '2026-12-02T08:00:00Z',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Pengguna',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Avatar & Identitas
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.deepOrange.shade100,
                      child: const Icon(
                        Icons.person,
                        size: 44,
                        color: Colors.deepOrange,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${dummyUser['nama']}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${dummyUser['email']}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Chip(
                      label: Text('Role: ${dummyUser['role']}'),
                      backgroundColor: Colors.deepOrange.shade50,
                      side: BorderSide.none,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Informasi Detail Akun (GET /auth/me)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.badge_outlined),
                    title: const Text('ID Pengguna'),
                    subtitle: Text('${dummyUser['id']}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.calendar_today_outlined),
                    title: const Text('Terdaftar Sejak'),
                    subtitle: Text('${dummyUser['created_at']}'),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    leading: Icon(Icons.vpn_key_outlined),
                    title: Text('Bearer Token'),
                    subtitle: Text('a1b2c3d4e5f6... (Dummy / 24 jam)'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Informasi Kesehatan Server (GET /health)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.dns_outlined, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'Info Server (GET /health)',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text('Service: ${dummyHealth['service']}'),
                    Text('Version: ${dummyHealth['version']}'),
                    Text('Server Time: ${dummyHealth['time']}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Logout (POST /auth/logout)
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginPage(),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Logout (POST /auth/logout)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
