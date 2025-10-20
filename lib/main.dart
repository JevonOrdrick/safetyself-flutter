import 'package:flutter/material.dart';
import 'main_menu_screen.dart'; // Import file baru untuk menu utama

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafetySelf',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue, // Warna biru sebagai dasar
          primary: Colors.blue[600]!, // Warna biru lebih tua untuk elemen penting
        ),
        useMaterial3: true, // Gunakan Material Design 3 untuk tampilan modern
      ),
      home: const MainMenuScreen(), // Ganti ke MainMenuScreen
    );
  }
}

// Kita tetap pertahankan WelcomeScreen untuk referensi jika diperlukan nanti
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ukuran layar untuk fleksibilitas
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white, // Latar belakang putih
      body: SafeArea( // Jaga elemen tetap terlihat di layar dengan notch
        child: Container(
          // Menambahkan efek membulat ke seluruh tampilan
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(16)), // Sesuaikan radius
            boxShadow: [
              BoxShadow(
                color: Colors.black26, // Bayangan lembut
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Sejajarkan elemen secara vertikal
            children: [
              // Bagian Atas: Judul
              Padding(
                padding: const EdgeInsets.only(top: 40.0), // Jarak dari atas
                child: Text(
                  'Wellcome', // Judul
                  style: TextStyle(
                    fontSize: 28, // Ukuran besar
                    fontWeight: FontWeight.bold, // Tebal
                    color: Colors.blue[800], // Biru tua
                  ),
                ),
              ),
              // Bagian Tengah: Logo dan Subjudul
              Column(
                mainAxisSize: MainAxisSize.min, // Hanya gunakan ruang yang dibutuhkan
                children: [
                  // Gambar Logo (digantikan dengan ikon untuk versi dasar)
                  Container(
                    width: 120, // Ukuran logo
                    height: 120,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue[50], // Warna latar belakang perisai
                      shape: BoxShape.circle, // Bentuk perisai bulat
                      border: Border.all(
                        color: Colors.blue[800]!, // Warna border biru
                        width: 2,
                      ),
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.yellow, // Warna helm kuning
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12, // Bayangan halus helm
                            blurRadius: 5,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.sentiment_very_satisfied, // Ikon wajah senyum
                        size: 60,
                        color: Colors.blue[800], // Warna biru untuk wajah
                      ),
                    ),
                  ),
                  const SizedBox(height: 10), // Jarak antara logo dan teks
                  // Teks "Self Screening Safety"
                  Text(
                    'Self Screening Safety',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue[600], // Biru sedang
                      fontWeight: FontWeight.w600, // Sedikit tebal
                    ),
                  ),
                ],
              ),
              // Bagian Bawah: Pesan Motivasi dan Tombol
              Column(
                mainAxisSize: MainAxisSize.min, // Hanya gunakan ruang yang dibutuhkan
                children: [
                  // Pesan Motivasi
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Text(
                      'Jangan abaikan kesehatan dan keselamatan, karena ada keluarga yang menunggu anda pulang dengan senyuman.',
                      textAlign: TextAlign.center, // Rata tengah
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue[700], // Biru tua lembut
                        fontStyle: FontStyle.italic, // Miring untuk efek motivasi
                        height: 1.5, // Jarak antar baris
                      ),
                    ),
                  ),
                  const SizedBox(height: 30), // Jarak antara teks dan tombol
                  // Tombol Screening
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigasi ke layar menu utama
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainMenuScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[600], // Warna biru untuk tombol
                        foregroundColor: Colors.white, // Warna teks putih
                        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32), // Padding dalam tombol
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30), // Sudut tombol membulat
                        ),
                        minimumSize: Size(screenSize.width * 0.8, 50), // Lebar tombol 80% layar
                      ),
                      child: const Text(
                        'Screening', // Teks tombol
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
