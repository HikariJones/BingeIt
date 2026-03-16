import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PersonDetailPage extends StatelessWidget {
  final Map<String, String> member;

  const PersonDetailPage({super.key, required this.member});

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final wasLaunched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!wasLaunched && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Gagal membuka tautan.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Anggota')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(member['foto'] ?? ''),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                member['nama'] ?? 'Nama tidak tersedia',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'About Me',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                member['aboutMe'] ?? 'Deskripsi belum tersedia.',
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 28),
              OutlinedButton.icon(
                onPressed: () => _openLink(context, member['linkedin'] ?? ''),
                icon: const Icon(Icons.business),
                label: const Text('LinkedIn'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _openLink(context, member['github'] ?? ''),
                icon: const Icon(Icons.code),
                label: const Text('GitHub'),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'KEMBALI',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
