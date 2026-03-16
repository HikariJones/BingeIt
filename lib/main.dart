import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==========================================
// 1. MAIN APP (Menggunakan MaterialApp)
// ==========================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Daftar Film',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ==========================================
// DATA MODEL (Untuk menyimpan data film)
// ==========================================
class Movie {
  final String title;
  final String imageUrl;
  final String description;

  Movie({
    required this.title,
    required this.imageUrl,
    required this.description,
  });
}

// Data Dummy Film
final List<Movie> movieList = [
  Movie(
    title: "Inception",
    imageUrl:
        "https://upload.wikimedia.org/wikipedia/id/7/7f/Inception_ver3.jpg",
    description:
        "Seorang pencuri yang memiliki kemampuan untuk memasuki mimpi orang lain dan mencuri rahasia dari alam bawah sadar mereka.",
  ),
  Movie(
    title: "Interstellar",
    imageUrl:
        "https://upload.wikimedia.org/wikipedia/id/b/bc/Interstellar_film_poster.jpg",
    description:
        "Sekelompok penjelajah luar angkasa melakukan perjalanan melalui lubang cacing di dekat Saturnus untuk mencari rumah baru bagi umat manusia.",
  ),
  Movie(
    title: "The Dark Knight",
    imageUrl: "https://upload.wikimedia.org/wikipedia/id/8/8a/Dark_Knight.jpg",
    description:
        "Batman harus menerima salah satu ujian psikologis dan fisik terbesar kemampuannya untuk melawan keadilan ketika ancaman yang dikenal sebagai Joker muncul.",
  ),
  Movie(
    title: "Avengers: Endgame",
    imageUrl:
        "https://upload.wikimedia.org/wikipedia/id/0/0d/Avengers_Endgame_poster.jpg",
    description:
        "Setelah peristiwa yang menghancurkan di Infinity War, Avengers yang tersisa berkumpul sekali lagi untuk membalikkan tindakan Thanos dan mengembalikan keseimbangan alam semesta.",
  ),
];

// ==========================================
// 2. HOME PAGE (Menampilkan ListView)
// ==========================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Film'),
        actions: [
          // Navigasi ke halaman About
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
          // Navigasi ke halaman Contact
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ContactPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          final movie = movieList[index];
          return GestureDetector(
            onTap: () {
              // Navigasi ke Detail Page saat item diklik (Navigator.push)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(movie: movie),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.all(10),
              child: Container(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    // Menampilkan Gambar
                    Image.network(
                      movie.imageUrl,
                      width: 80,
                      height: 120,
                      fit: BoxFit.cover,
                      // Penanganan error jika URL gambar tidak bisa dimuat
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 80),
                    ),
                    const SizedBox(width: 15),
                    // Menampilkan Judul
                    Expanded(
                      child: Text(
                        movie.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// 3. DETAIL PAGE
// ==========================================
class DetailPage extends StatelessWidget {
  final Movie movie;

  const DetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Film')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.network(
                movie.imageUrl,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 150),
              ),
              const SizedBox(height: 20),
              Text(
                movie.title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              Text(
                movie.description,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 30),
              // Tombol Kembali (Navigator.pop)
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali ke Halaman Utama'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 4. ABOUT PAGE
// ==========================================
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.movie_creation, size: 100, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                'My Movie App',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Aplikasi ini dibuat untuk memenuhi Tugas Mid Project mata kuliah Pemrograman Mobile.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              // Tombol Kembali (Navigator.pop)
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 5. CONTACT PAGE
// ==========================================
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Info')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto Profil (Gunakan placeholder atau URL foto Anda)
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  'https://picsum.photos/200', // Ganti dengan URL foto asli jika ada
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Nama: John Doe', // Ganti dengan nama Anda
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'NIM: 123456789', // Ganti dengan NIM Anda
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              const Text(
                'Email: johndoe@student.university.ac.id', // Ganti dengan Email Anda
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              // Tombol Kembali (Navigator.pop)
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
