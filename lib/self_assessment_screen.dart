import 'package:flutter/material.dart';

class SelfAssessmentScreen extends StatefulWidget {
  const SelfAssessmentScreen({super.key});

  @override
  State<SelfAssessmentScreen> createState() => _SelfAssessmentScreenState();
}

class _SelfAssessmentScreenState extends State<SelfAssessmentScreen> {
  // Map untuk menyimpan jawaban untuk setiap pertanyaan
  final Map<int, String?> _answers = {};

  // Daftar pertanyaan
  final List<String> _questions = [
    'Apakah Anda merasa pusing, lemas, atau berdebar?',
    'Apakah Anda tidur cukup semalam (≥6 jam)?',
    'Apakah Anda merasa sesak napas atau sulit bernapas?',
    'Apakah Anda mengonsumsi alkohol dalam 24 jam terakhir?',
    'Apakah Anda sedang minum obat yang menyebabkan kantuk?',
    'Bagaimana tingkat energi Anda sekarang?',
    'Bagaimana tingkat fokus Anda sekarang?',
    'Apakah Anda secara fisik sehat untuk melakukan pekerjaan ini?',
    'Apakah Anda mengerti risiko yang akan terjadi saat melaksanakan pekerjaan ini?',
    'Sudahkah Anda melakukan tindakan untuk mengurangi bahaya yang mungkin terjadi?',
    'Apakah Anda memiliki APD yang benar untuk pekerjaan ini?',
    'Apakah Anda memiliki peralatan yang benar untuk melakukan pekerjaan ini?',
  ];

  // Daftar pilihan jawaban untuk setiap pertanyaan
  final List<List<String>> _answerOptions = [
    ['Tidak', 'Sedikit', 'Ya'],
    ['Ya', 'Kurang dari 6 jam tapi merasa cukup', 'Tidak'],
    ['Tidak', 'Sedikit', 'Ya'],
    ['Tidak', 'Sedikit', 'Ya'],
    ['Tidak', 'Ya, tapi dosis kecil', 'Ya, dosis penuh'],
    ['Sangat semangat (4–5)', 'Cukup bertenaga (2–3)', 'Sangat lelah (1)'],
    ['Sangat fokus (4–5)', 'Cukup fokus (2–3)', 'Tidak fokus (1)'],
    ['Ya', 'Ragu-ragu', 'Tidak'],
    ['Ya', 'Sebagian', 'Tidak'],
    ['Sudah', 'Sebagian', 'Belum'],
    ['Ya, lengkap', 'Sebagian', 'Tidak ada'],
    ['Ya, lengkap', 'Sebagian', 'Tidak ada'],
  ];

  // Skoring untuk setiap jawaban
  final List<List<int>> _scoringRules = [
    [0, 1, 2], // Gejala: Tidak=0, Sedikit=1, Ya=2
    [0, 1, 2], // Tidur: Ya=0, Kurang tapi cukup=1, Tidak=2
    [0, 1, 2], // Gejala: Tidak=0, Sedikit=1, Ya=2
    [0, 1, 2], // Risiko: Tidak=0, Sedikit=1, Ya=2
    [0, 1, 2], // Obat kantuk: Tidak=0, Ya kecil=1, Ya penuh=2
    [0, 1, 2], // Energi: Sangat=0, Cukup=1, Sangat lelah=2
    [0, 1, 2], // Fokus: Sangat=0, Cukup=1, Tidak=2
    [0, 1, 2], // Fisik: Ya=0, Ragu=1, Tidak=2
    [0, 1, 2], // Risiko: Ya=0, Sebagian=1, Tidak=2
    [0, 1, 2], // Tindakan: Sudah=0, Sebagian=1, Belum=2
    [0, 1, 2], // APD: Lengkap=0, Sebagian=1, Tidak ada=2
    [0, 1, 2], // Peralatan: Lengkap=0, Sebagian=1, Tidak ada=2
  ];

  // Aturan kritis (berbasis 1)
  final Set<int> _criticalAlertRules = {2, 3, 4, 7, 8, 9, 10, 11};

  // Fungsi untuk mendapatkan skor berdasarkan jawaban
  int _getScoreForAnswer(int questionIndex, String? answer) {
    if (answer == null) return -1; // Jawaban belum dipilih
    final optionIndex = _answerOptions[questionIndex].indexOf(answer);
    if (optionIndex != -1) {
      return _scoringRules[questionIndex][optionIndex];
    }
    return -1; // Jawaban tidak valid
  }

  // Fungsi untuk menghitung status
  ({String status, Color color, bool canProceed}) _calculateStatus() {
    // Jika ada pertanyaan yang belum dijawab, tidak bisa melanjutkan
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == null) {
        return (status: 'Belum Lengkap', color: Colors.grey, canProceed: false);
      }
    }

    // Periksa aturan kritis (berbasis 1, jadi indeks array perlu dikurangi 1)
    for (int qNum in _criticalAlertRules) {
      final questionIndex = qNum - 1;
      final score = _getScoreForAnswer(questionIndex, _answers[questionIndex]);
      if (score == 2) {
        return (status: 'Sakit (Critical)', color: Colors.red, canProceed: false);
      }
    }

    bool hasScoreOne = false;
    for (int i = 0; i < _questions.length; i++) {
      final score = _getScoreForAnswer(i, _answers[i]);
      if (score == 1) {
        hasScoreOne = true;
      } else if (score == 2) {
        // Jika ada skor 2 yang bukan di daftar kritis, statusnya Waspada
        return (status: 'Waspada', color: Colors.orange, canProceed: true);
      }
    }

    // Jika semua skor 0
    if (!hasScoreOne) {
      return (status: 'Aman', color: Colors.green, canProceed: true);
    }

    // Jika ada skor 1 tapi tidak ada skor 2
    return (status: 'Waspada', color: Colors.orange, canProceed: true);
  }

  // Fungsi untuk menampilkan toast
  void _showCriticalAlertToast(BuildContext context) {
    final snackBar = SnackBar(
      content: Text(
        'Maaf, Anda belum bisa lolos self-assessment. Mohon istirahat dan hubungi atasan/petugas kesehatan sesuai prosedur.',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 5),
      behavior: SnackBarBehavior.floating,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final statusInfo = _calculateStatus();

    return Scaffold(
      // Latar belakang putih polos dengan sudut melengkung (untuk iOS)
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(16)), // Sudut layar melengkung
          ),
          child: Column(
            children: [
              // Judul dengan warna hijau toska lembut
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF2CA8A0), // Hijau toska lembut
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  'SELF ASSESSMENT',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20), // Jarak dari judul ke daftar
              // Daftar pertanyaan
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ListView.builder(
                    itemCount: _questions.length,
                    itemBuilder: (context, index) {
                      return _buildQuestionCard(index);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10), // Jarak dari daftar ke badge
              // Badge Status
              if (_answers.values.where((element) => element != null).isNotEmpty) // Tampilkan hanya jika ada jawaban
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: statusInfo.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusInfo.color, width: 1),
                  ),
                  child: Text(
                    statusInfo.status,
                    style: TextStyle(
                      color: statusInfo.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const SizedBox(height: 10), // Jarak dari badge ke tombol
              // Tombol Lanjut (Submit jika status kritis)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!statusInfo.canProceed) {
                        // Kembali ke halaman awal jika kritis
                        _showCriticalAlertToast(context);
                        Navigator.popUntil(context, (route) => route.isFirst);
                      } else {
                        // TODO: Handle lanjut ke halaman berikutnya
                        print('Self Assessment Answers:');
                        for (int i = 0; i < _questions.length; i++) {
                          print('${_questions[i]}: ${_answers[i] ?? "Belum dijawab"}');
                        }
                        print('Status: ${statusInfo.status}');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      statusInfo.canProceed ? 'Lanjut' : 'Submit', // Ganti teks tombol sesuai status
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey.shade300, // Garis tepi abu muda
          width: 1,
        ),
      ),
      color: Colors.grey.shade100, // Latar abu terang (#F9F9F9 setara dengan grey[100])
      elevation: 0, // Tanpa bayangan
      margin: const EdgeInsets.only(bottom: 16), // Jarak antar elemen
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Teks pertanyaan
            Text(
              _questions[index],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333), // Teks abu gelap (#333)
              ),
            ),
            const SizedBox(height: 12), // Jarak antara pertanyaan dan pilihan
            // Pilihan jawaban
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                _answerOptions[index].length,
                (optionIndex) {
                  final isSelected = _answers[index] == _answerOptions[index][optionIndex];
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _answers[index] = _answerOptions[index][optionIndex];
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? const Color(0xFF2CA8A0) // Warna hijau toska saat dipilih
                              : Colors.grey.shade100, // Warna abu terang saat tidak dipilih
                          foregroundColor: isSelected
                              ? Colors.white
                              : const Color(0xFF333333), // Teks abu gelap
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: isSelected
                                  ? const Color(0xFF2CA8A0) // Border hijau toska saat dipilih
                                  : Colors.grey.shade300, // Border abu muda saat tidak dipilih
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          _answerOptions[index][optionIndex],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF333333), // Teks abu gelap saat tidak dipilih
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}