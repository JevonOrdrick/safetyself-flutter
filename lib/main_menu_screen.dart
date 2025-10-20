import 'package:flutter/material.dart';
import 'identity_form_screen.dart'; // Asumsi kita masuk ke screening kesehatan dari sini

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  bool _kesehatanSelesai = false; // Status untuk melacak apakah screening kesehatan selesai

  // Fungsi untuk menandai bahwa screening kesehatan selesai
  void _markKesehatanSelesai() {
    setState(() {
      _kesehatanSelesai = true;
    });
  }

  // Fungsi untuk menampilkan toast
  void _showLockAlertToast(BuildContext context) {
    final snackBar = SnackBar(
      content: Text(
        'Silakan lakukan Screening Kesehatan terlebih dahulu sebelum melanjutkan ke Screening Keselamatan.',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.orange,
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Latar belakang putih
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(16)), // Sudut layar membulat
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
              children: [
                // Judul "SELAMAT DATANG"
                Container(
                  width: double.infinity, // Agar bisa rata tengah teks
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    'SELAMAT DATANG',
                    textAlign: TextAlign.center, // Teks judul rata tengah
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2CA8A0), // Aksen hijau toska
                    ),
                  ),
                ),
                const SizedBox(height: 40), // Jarak dari judul ke kartu
                // Kartu "Screening Kesehatan"
                _buildMenuCard(
                  title: 'Screening Kesehatan',
                  description: 'Assessment kesehatan pribadi',
                  icon: Icons.health_and_safety, // Ikon untuk kesehatan
                  color: Colors.teal.shade50, // Warna teal lembut
                  isActive: true, // Kartu aktif
                  onTap: () async {
                    // Navigasi ke layar screening kesehatan
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const IdentityFormScreen()),
                    );
                    // Periksa hasil kembali dari IdentityFormScreen
                    if (result == true) {
                      _markKesehatanSelesai(); // Tandai kesehatan selesai jika form disubmit
                    }
                  },
                ),
                const SizedBox(height: 20), // Jarak antar kartu
                // Kartu "Screening Keselamatan"
                _buildMenuCard(
                  title: 'Screening Keselamatan',
                  description: 'Assessment keselamatan kerja',
                  icon: Icons.shield, // Ikon untuk keselamatan
                  color: Colors.grey.shade300, // Warna abu-abu pudar untuk non-aktif
                  isActive: _kesehatanSelesai, // Aktif hanya jika kesehatan selesai
                  onTap: _kesehatanSelesai
                      ? () {
                          // TODO: Navigasi ke layar screening keselamatan ketika aktif
                          print('Menuju Screening Keselamatan');
                        }
                      : () {
                          // Tampilkan toast jika diklik saat non-aktif
                          _showLockAlertToast(context);
                        },
                  isLocked: !_kesehatanSelesai, // Tampilkan gembok jika non-aktif
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required bool isActive,
    required VoidCallback onTap,
    bool isLocked = false,
  }) {
    return GestureDetector(
      onTap: isActive ? onTap : null, // Non-aktifkan tap jika tidak aktif
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24), // Sudut sangat membulat
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [], // Bayangan hanya untuk kartu aktif
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              // Ikon di kiri
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF2CA8A0) : Colors.grey.shade500, // Aksen warna atau abu
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16), // Jarak antara ikon dan teks
              // Teks judul dan deskripsi
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isActive ? const Color(0xFF2CA8A0) : Colors.grey.shade600, // Warna hijau toska jika aktif
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: isActive ? Colors.grey.shade700 : Colors.grey.shade500, // Warna lebih pudar jika non-aktif
                      ),
                    ),
                  ],
                ),
              ),
              // Ikon gembok jika terkunci
              if (isLocked)
                Icon(
                  Icons.lock,
                  color: Colors.grey.shade500,
                  size: 24,
                ),
              // Ikon panah jika aktif
              if (isActive)
                Icon(
                  Icons.arrow_forward_ios,
                  color: const Color(0xFF2CA8A0),
                  size: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }
}