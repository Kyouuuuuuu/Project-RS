import 'package:flutter/material.dart';

// Model Data Rumah Sakit
class HospitalData {
  String namaRs;
  String kodeSirs;
  String kelasRs;
  String noIzinOperasional;
  DateTime masaBerlaku;

  HospitalData({
    required this.namaRs,
    required this.kodeSirs,
    required this.kelasRs,
    required this.noIzinOperasional,
    required this.masaBerlaku,
  });

  // Menghitung sisa hari izin operasional
  int get sisaHari {
    final selisih = masaBerlaku.difference(DateTime.now()).inDays;
    return selisih < 0 ? 0 : selisih;
  }
}

// Global Notifier sederhana agar state ter-sync di semua Screen
class HospitalState extends ChangeNotifier {
  static final HospitalState _instance = HospitalState._internal();
  factory HospitalState() => _instance;
  HospitalState._internal();

  // Data Default (Awal)
  HospitalData data = HospitalData(
    namaRs: 'RS Medika Utama',
    kodeSirs: '3404123',
    kelasRs: 'Kelas C',
    noIzinOperasional: '445/782/PERIJINAN/2021',
    masaBerlaku: DateTime(2026, 12, 24),
  );

  void updateData(HospitalData newData) {
    data = newData;
    notifyListeners(); // Memberitahu UI untuk merender ulang data terbaru
  }
}