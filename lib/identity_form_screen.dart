import 'package:flutter/material.dart';

// Tidak perlu import self_assessment_screen.dart lagi karena kita kembali ke menu

class IdentityFormScreen extends StatefulWidget {
  const IdentityFormScreen({super.key});

  @override
  State<IdentityFormScreen> createState() => _IdentityFormScreenState();
}

class _IdentityFormScreenState extends State<IdentityFormScreen> {
  final TextEditingController _namaController = TextEditingController();
  String? _selectedUlp = "Banyuwangi Kota"; // Default value
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  final List<String> _ulpList = [
    "Banyuwangi Kota",
    "Rogojampi",
    "Genteng",
    "Jajag",
    "Muncar",
  ];

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  'FORM IDENTITAS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 30), // Jarak dari judul ke form
              // Kartu form
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Colors.grey.shade300, // Garis tepi abu muda
                        width: 1,
                      ),
                    ),
                    color: Colors.grey.shade100, // Latar abu terang (#F9F9F9 setara dengan grey[100])
                    elevation: 0, // Tanpa bayangan
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Bidang input Nama
                          const Text(
                            'Nama',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _namaController,
                            decoration: InputDecoration(
                              hintText: 'Value',
                              filled: true,
                              fillColor: Colors.grey.shade100, // Latar abu terang (#F9F9F9)
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none, // Tidak ada border tambahan
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              hintStyle: TextStyle(
                                color: Colors.grey.shade600, // Hint lebih pudar
                              ),
                            ),
                            style: const TextStyle(
                              color: Color(0xFF333333), // Teks abu gelap (#333)
                            ),
                          ),
                          const SizedBox(height: 20), // Jarak antar elemen
                          // Bidang dropdown ULP
                          const Text(
                            'ULP',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100, // Latar abu terang (#F9F9F9)
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.transparent, // Tidak ada border tambahan
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: DropdownButton<String>(
                              value: _selectedUlp,
                              icon: const Icon(Icons.arrow_drop_down),
                              iconSize: 24,
                              elevation: 16,
                              style: const TextStyle(
                                color: Color(0xFF333333), // Teks abu gelap (#333)
                                fontSize: 16,
                              ),
                              underline: Container(), // Hilangkan garis bawah default
                              onChanged: (String? newValue) {
                                setState(() {
                                  _selectedUlp = newValue;
                                });
                              },
                              items: _ulpList.map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                              isExpanded: true, // Isi lebar penuh
                            ),
                          ),
                          const SizedBox(height: 20), // Jarak antar elemen
                          // Bidang Tanggal dan Waktu (dua kolom)
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Tanggal',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100, // Latar abu terang (#F9F9F9)
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.transparent, // Tidak ada border tambahan
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '${_selectedDate.day} ${_getMonthName(_selectedDate.month)} ${_selectedDate.year}',
                                            style: const TextStyle(
                                              color: Color(0xFF333333), // Teks abu gelap (#333)
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              final DateTime? picked = await showDatePicker(
                                                context: context,
                                                initialDate: _selectedDate,
                                                firstDate: DateTime(2000),
                                                lastDate: DateTime(2101),
                                              );
                                              if (picked != null && picked != _selectedDate) {
                                                setState(() {
                                                  _selectedDate = picked;
                                                });
                                              }
                                            },
                                            icon: const Icon(Icons.calendar_today),
                                            iconSize: 18,
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16), // Jarak antar kolom
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Waktu',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100, // Latar abu terang (#F9F9F9)
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.transparent, // Tidak ada border tambahan
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '${_selectedTime.format(context)} WIB',
                                            style: const TextStyle(
                                              color: Color(0xFF333333), // Teks abu gelap (#333)
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              final TimeOfDay? picked = await showTimePicker(
                                                context: context,
                                                initialTime: _selectedTime,
                                              );
                                              if (picked != null && picked != _selectedTime) {
                                                setState(() {
                                                  _selectedTime = picked;
                                                });
                                              }
                                            },
                                            icon: const Icon(Icons.access_time),
                                            iconSize: 18,
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30), // Jarak dari form ke tombol
              // Tombol Submit
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Kembali ke MainMenuScreen dan tandai kesehatan selesai
                      Navigator.pop(context, true); // Kembali dengan argumen bahwa kesehatan selesai
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Submit',
                      style: TextStyle(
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

  // Fungsi bantuan untuk mendapatkan nama bulan
  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    if (month >= 1 && month <= 12) {
      return months[month - 1];
    }
    return '';
  }
}