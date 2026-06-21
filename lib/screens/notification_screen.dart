import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> notifications = [
      "Sistem: Selamat datang di SpaceNews Portal!",
      "Berita Baru: Misi Artemis Internasional diluncurkan minggu ini.",
      "Info Proyek: Integrasi Firebase Firestore Berhasil disinkronkan."
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.indigo),
            title: Text(notifications[index]),
            subtitle: const Text('Baru saja'),
          );
        },
      ),
    );
  }
}