import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/person_detail_page.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  static const List<Map<String, String>> members = [
    {
      'nama': 'Christian Kumontoy',
      'nim': '10110001',
      'email': 'anggota1@kampus.ac.id',
      'foto': 'https://picsum.photos/seed/picsum1/200',
      'aboutMe':
          'Saya adalah anggota pertama yang berfokus pada desain antarmuka dan pengalaman pengguna aplikasi Binge It.',
      'linkedin': 'https://www.linkedin.com/',
      'github': 'https://github.com/',
    },
    {
      'nama': 'Chantika Tombey',
      'nim': '10110002',
      'email': 'anggota2@kampus.ac.id',
      'foto': 'https://picsum.photos/seed/picsum2/200',
      'aboutMe':
          'Saya menangani implementasi fitur utama aplikasi, termasuk integrasi data film dan alur navigasi.',
      'linkedin': 'https://www.linkedin.com/',
      'github': 'https://github.com/',
    },
    {
      'nama': 'Hikari Jones',
      'nim': '10110003',
      'email': 'anggota3@kampus.ac.id',
      'foto': 'https://picsum.photos/seed/picsum3/200',
      'aboutMe':
          'Saya berperan dalam pengujian, perapihan kode, dan memastikan aplikasi berjalan stabil di berbagai perangkat.',
      'linkedin': 'https://www.linkedin.com/',
      'github': 'https://github.com/',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Anggota Kelompok')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                return Card(
                  color: const Color(0xFF1E1E1E),
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PersonDetailPage(member: member),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(member['foto']!),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  member['nama']!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'NIM: ${member['nim']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  member['email']!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: Colors.white54,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'KEMBALI',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
