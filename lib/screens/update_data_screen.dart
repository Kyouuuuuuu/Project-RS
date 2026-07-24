import 'package:flutter/material.dart';
import 'package:gabut_flutter/models/hospital_state.dart';

class UpdateDataScreen extends StatefulWidget {
  const UpdateDataScreen({super.key});

  @override
  State<UpdateDataScreen> createState() => _UpdateDataScreenState();
}

class _UpdateDataScreenState extends State<UpdateDataScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _namaController;
  late TextEditingController _kodeSirsController;
  late TextEditingController _noIzinController;
  
  String _selectedKelas = 'Kelas C';
  DateTime _selectedDate = DateTime.now();

  final List<String> _kelasList = ['Kelas A', 'Kelas B', 'Kelas C', 'Kelas D'];

  @override
  void initState() {
    super.initState();
    // Load data awal dari state
    final currentData = HospitalState().data;
    _namaController = TextEditingController(text: currentData.namaRs);
    _kodeSirsController = TextEditingController(text: currentData.kodeSirs);
    _noIzinController = TextEditingController(text: currentData.noIzinOperasional);
    _selectedKelas = currentData.kelasRs;
    _selectedDate = currentData.masaBerlaku;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kodeSirsController.dispose();
    _noIzinController.dispose();
    super.dispose();
  }

  // Fungsi Pilih Tanggal Masa Berlaku
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Fungsi Simpan dan Update Data Ke State
  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final updatedData = HospitalData(
        namaRs: _namaController.text,
        kodeSirs: _kodeSirsController.text,
        kelasRs: _selectedKelas,
        noIzinOperasional: _noIzinController.text,
        masaBerlaku: _selectedDate,
      );

      // Simpan data baru
      HospitalState().updateData(updatedData);

      // SnackBar Berhasil
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: const [
              Icon(Icons.check_circle_outline, color: Colors.white),
              SizedBox(width: 8),
              Text('Data berhasil diperbarui!'),
            ],
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );

      // Kembali ke layar sebelumnya
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E1A47), // Warna ungu tua sesuai gambar
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            const Text(
              'Perbarui Data RS',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: _saveData,
              child: const Text('Simpan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildKartuIdentitasForm(),
                const SizedBox(height: 16),
                _buildKartuLegalitasForm(),
                const SizedBox(height: 24),
                
                // Tombol Simpan Perubahan Utama
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _saveData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E1A47),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    icon: const Icon(Icons.check, size: 20),
                    label: const Text(
                      'SIMPAN PERUBAHAN',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'INTERNAL USE ONLY - ARSSI',
                  style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w600, letterSpacing: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Form bagian Kartu Identitas
  Widget _buildKartuIdentitasForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.night_shelter_outlined, size: 20, color: Colors.black87),
              SizedBox(width: 8),
              Text('KARTU IDENTITAS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('NAMA RS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 6),
          TextFormField(
            controller: _namaController,
            decoration: _inputDecoration('Masukkan nama rumah sakit'),
          ),
          const SizedBox(height: 14),
          const Text('KODE SIRS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 6),
          TextFormField(
            controller: _kodeSirsController,
            decoration: _inputDecoration('Masukkan kode SIRS'),
          ),
          const SizedBox(height: 14),
          const Text('KELAS RS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            value: _selectedKelas,
            decoration: _inputDecoration('Pilih Kelas').copyWith(
              fillColor: const Color(0xFFFEF9C3), // Warna kuning soft seperti desain
              filled: true,
            ),
            items: _kelasList.map((kelas) {
              return DropdownMenuItem(value: kelas, child: Text(kelas));
            }).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedKelas = val);
            },
          ),
          const SizedBox(height: 4),
          const Text(
            '* Perubahan kategori kelas terdeteksi',
            style: TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  // Form bagian Kartu Legalitas
  Widget _buildKartuLegalitasForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.edit_document, size: 20, color: Colors.black87),
              SizedBox(width: 8),
              Text('KARTU LEGALITAS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('NO IZIN OPERASIONAL', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 6),
          TextFormField(
            controller: _noIzinController,
            decoration: _inputDecoration('Masukkan nomor izin'),
          ),
          const SizedBox(height: 14),
          const Text('MASA BERLAKU', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 6),
          InkWell(
            onTap: () => _selectDate(context),
            child: IgnorePointer(
              child: TextFormField(
                controller: TextEditingController(
                  text: "${_selectedDate.day} ${_getBulanNama(_selectedDate.month)} ${_selectedDate.year}",
                ),
                decoration: _inputDecoration('').copyWith(
                  suffixIcon: const Icon(Icons.calendar_today_outlined, size: 20, color: Colors.black54),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // Container Unggah Sertifikat Baru
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400, style: BorderStyle.solid), // BISA DIGANTI DASHER DENGAN PACKAGE CUSTOM
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0xFFE9D5FF),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Color(0xFF7E22CE)),
                    onPressed: () {
                      // Logic picker file sertifikat
                    },
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'UNGGAH SERTIFIKAT BARU',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF7E22CE)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }

  String _getBulanNama(int month) {
    const bulan = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
    return bulan[month - 1];
  }
}