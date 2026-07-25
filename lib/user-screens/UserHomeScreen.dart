import 'package:flutter/material.dart';
import 'package:gabut_flutter/models/hospital_state.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: ListenableBuilder(
        listenable: HospitalState(),
        builder: (context, _) {
          final data = HospitalState().data;

          return SingleChildScrollView(
            child: Column(
              children: [
                // 1. HEADER DENGAN BACKGROUND UNGU TUA
                _buildHeader(context, data),

                // 2. KARTU IDENTITAS & LEGALITAS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: _buildIdentitasLegalitasCard(data),
                ),

                // 3. KARTU PIMPINAN & MANAJEMEN
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: _buildPimpinanManajemenCard(),
                ),

                // 4. KARTU FASILITAS & AKREDITASI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: _buildFasilitasAkreditasiCard(),
                ),

                const SizedBox(height: 16),
                const Text(
                  'INTERNAL USE ONLY - ARSSI',
                  style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w600, letterSpacing: 1.2),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF2E1A47),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Cari RS',
          ),
        ],
      ),
    );
  }

  // --- WIDGET HEADER ---
  Widget _buildHeader(BuildContext context, HospitalData data) {
    return Container(
      padding: const EdgeInsets.only(top: 48, left: 20, right: 20, bottom: 24),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B), // Warna Navy / Ungu Tua
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Beranda', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('ARSSI - RS UPDATE', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w500)),
                ],
              ),
              const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF334155),
                child: Icon(Icons.person_outline, color: Colors.white, size: 20),
              )
            ],
          ),
          const SizedBox(height: 20),

          // Nama RS & Badge Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.namaRs,
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: const [
                        Icon(Icons.location_on_outlined, color: Colors.grey, size: 14),
                        SizedBox(width: 4),
                        Text('Kab. Sleman, D.I. Yogyakarta', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade700,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.verified, color: Colors.white, size: 14),
                    SizedBox(width: 4),
                    Text('TERVERIFIKASI', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 3 Ringkasan Metric Card
          Row(
            children: [
              Expanded(child: _buildMetricItem('135', 'TOTAL TT', null, Colors.white10)),
              const SizedBox(width: 8),
              Expanded(child: _buildMetricItem('Paripurna', 'AKREDITASI', Icons.star, Colors.white10)),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red.shade600,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('SEGERA BERAKHIR', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 6),
                      const Text('IZIN\nOPERASIONAL', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, height: 1.1)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String value, String label, IconData? icon, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: Colors.amber, size: 14),
                const SizedBox(width: 4),
              ],
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // --- KARTU 1: IDENTITAS & LEGALITAS ---
  Widget _buildIdentitasLegalitasCard(HospitalData data) {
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
              Icon(Icons.badge_outlined, color: Color(0xFF2E1A47), size: 20),
              SizedBox(width: 8),
              Text('Identitas & Legalitas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          _buildTextLabelValue('KODE SIRS', data.kodeSirs),
          const SizedBox(height: 12),
          _buildTextLabelValue('KELAS RUMAH SAKIT', 'Tipe B - Swasta'),
          const SizedBox(height: 12),
          _buildTextLabelValue('NOMOR IZIN OPERASIONAL', data.noIzinOperasional),
          const SizedBox(height: 12),
          const Text('MASA BERLAKU', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                '15 Desember 2024', // Bisa diganti variabel dinamis
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 12),
                    const SizedBox(width: 4),
                    Text('Segera Berakhir', style: TextStyle(color: Colors.red.shade700, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- KARTU 2: PIMPINAN & MANAJEMEN ---
  Widget _buildPimpinanManajemenCard() {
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
              Icon(Icons.people_outline, color: Color(0xFF2E1A47), size: 20),
              SizedBox(width: 8),
              Text('Pimpinan & Manajemen', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          _buildContactTile('DIREKTUR UTAMA', 'dr. Rahmawati, Sp.A', '0812-3456-7890'),
          const SizedBox(height: 12),
          _buildContactTile('PIC ARSSI', 'Budi Santoso, S.Kep.', '0815-9876-5432'),
        ],
      ),
    );
  }

  Widget _buildContactTile(String title, String name, String phone) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              Text(phone, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.call, size: 14, color: Colors.white),
            label: const Text('Hubungi', style: TextStyle(fontSize: 12, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E1A47),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          )
        ],
      ),
    );
  }

  // --- KARTU 3: FASILITAS & AKREDITASI ---
  Widget _buildFasilitasAkreditasiCard() {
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
              Icon(Icons.medical_services_outlined, color: Color(0xFF2E1A47), size: 20),
              SizedBox(width: 8),
              Text('Fasilitas & Akreditasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          
          // KARS Status Bar
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(8),
              border: const Border(left: BorderSide(color: Color(0xFF2E1A47), width: 4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('KARS STATUS', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Hingga: 22 Januari 2027', style: TextStyle(fontSize: 12, color: Colors.black87)),
                  ],
                ),
                Row(
                  children: const [
                    Text('Paripurna', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    SizedBox(width: 4),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Grid Ruangan (VIP, Kelas 1, 2, 3)
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 2.2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: [
              _buildRoomTile('15', 'VIP/VVIP'),
              _buildRoomTile('40', 'KELAS I'),
              _buildRoomTile('50', 'KELAS II'),
              _buildRoomTile('30', 'KELAS III'),
            ],
          ),
          const SizedBox(height: 12),

          // Chip Layanan Unggulan
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildServiceChip('Hemodialisa'),
              _buildServiceChip('Klinik Jantung'),
              _buildServiceChip('Ibu & Anak'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRoomTile(String count, String label) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: Color(0xFFF8FAFC) == Colors.white ? MainAxisAlignment.center : MainAxisAlignment.center,
        children: [
          Text(count, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildServiceChip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 11, color: Color(0xFF7E22CE), fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildTextLabelValue(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }
}