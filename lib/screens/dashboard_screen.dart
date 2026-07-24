import 'package:flutter/material.dart';
import 'package:gabut_flutter/models/hospital_state.dart';

// Import file screen lain jika ingin navigasi langsung lewat Bottom Navigation
// Atau sesuaikan dengan alur navigasi aplikasi kamu
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Contoh penanganan navigasi berdasarkan indeks BottomNav
    switch (index) {
      case 0:
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/history');
        break;
      case 3:
        // Pindah ke Settings / Notification Screen
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildWelcomeSection(),
              _buildAlertCards(),
              _buildQuickNavigation(),
              _buildWeeklyChart(),
              _buildFooter(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // ==================== KOMPONEN-KOMPONEN UI ====================

  // 1. Header (AppBar Kustom Hitam)
  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              CircleAvatar(
                radius: 20,
                // Menggunakan NetworkImage atau AssetImage jika ada di lokal
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32'),
              ),
              SizedBox(width: 12),
              Text(
                'RS-Update ARSSI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {
              // Jalankan aksi navigasi ke NotificationScreen
              // Navigator.pushNamed(context, '/notification');
            },
          ),
        ],
      ),
    );
  }

  // 2. Section Salam Selamat Datang
  Widget _buildWelcomeSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Selamat Datang, Admin\nUtama',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.2,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Update data rumah sakit Anda secara berkala\nuntuk kepatuhan ARSSI.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // 3. Section Kartu Peringatan (Izin & Akreditasi)
  Widget _buildAlertCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          _buildPentingCard(),
          const SizedBox(height: 16),
          _buildAktifCard(),
        ],
      ),
    );
  }

  // 3a. Kartu PENTING - Izin Operasional
 // Pada _buildPentingCard() di DashboardScreen, ubah teks static menjadi seperti ini:

  Widget _buildPentingCard() {
    return ListenableBuilder(
      listenable: HospitalState(),
      builder: (context, _) {
        final data = HospitalState().data;
        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.red.shade100, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTag('PENTING', Colors.red.shade50, Colors.red.shade700),
                  Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 24),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Izin Operasional',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'No. Izin: ${data.noIzinOperasional}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${data.sisaHari}', // Terupdate Otomatis
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text('Hari lagi', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/update-data');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('PERBARUI'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // 3b. Kartu AKTIF - Akreditasi KARS
  Widget _buildAktifCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.shade100, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTag('AKTIF', const Color(0xFFF3E8FF), const Color(0xFF7E22CE)),
              const Icon(Icons.check_circle_outline, color: Color(0xFF7E22CE), size: 24),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Akreditasi KARS',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Status akreditasi berlaku hingga 20\nDesember 2026.',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),
          _buildProgressBar(0.85),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Kepatuhan Data', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              const Text('85%', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // Helper untuk Tag (Status Badge)
  Widget _buildTag(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // Helper untuk Progress Bar Kepatuhan Data
  Widget _buildProgressBar(double value) {
    return Container(
      height: 8,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(4),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF9333EA), // Warna ungu aksen
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  // 4. Section Navigasi Cepat (Grid Menu)
  Widget _buildQuickNavigation() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Navigasi Cepat',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _buildNavButton(
                Icons.person_outline,
                'Lihat Profil',
                onTap: () {
                  // Navigator.pushNamed(context, '/profile');
                },
              ),
              _buildNavButton(
                Icons.description_outlined,
                'Update Data',
                onTap: () {
                  // Navigator.pushNamed(context, '/update-data');
                },
              ),
              _buildNavButton(
                Icons.history,
                'Histori',
                onTap: () {
                  // Navigator.pushNamed(context, '/history');
                },
              ),
              _buildNavButton(
                Icons.notifications_none,
                'Notifikasi',
                onTap: () {
                  // Navigator.pushNamed(context, '/notification');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper Item Tombol Grid Navigasi
  Widget _buildNavButton(IconData icon, String label, {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E8FF), // Ungu muda lembut
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: const Color(0xFF9333EA), size: 22),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 5. Section Grafik Aktivitas Mingguan
  Widget _buildWeeklyChart() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Aktivitas Update Mingguan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 130,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildChartBar('SEN', 0.35),
                  _buildChartBar('SEL', 0.55),
                  _buildChartBar('RAB', 0.25),
                  _buildChartBar('KAM', 1.0, isMax: true), // Puncak aktivitas
                  _buildChartBar('JUM', 0.45),
                  _buildChartBar('SAB', 0.65),
                  _buildChartBar('MIN', 0.35),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Batang Grafik Per Hari
  Widget _buildChartBar(String day, double heightFactor, {bool isMax = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: heightFactor,
              child: Container(
                width: 28,
                decoration: BoxDecoration(
                  color: isMax ? Colors.black : Colors.grey[200],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isMax ? Colors.black : Colors.grey[500],
          ),
        ),
      ],
    );
  }

  // 6. Section Footer Teks
  Widget _buildFooter() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24.0),
      child: Center(
        child: Text(
          'INTERNAL USE ONLY - ARSSI',
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  // 7. Bottom Navigation Bar Material 3
  Widget _buildBottomNavigationBar() {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: _onItemTapped,
      backgroundColor: Colors.white,
      elevation: 0,
      indicatorColor: const Color(0xFFE9D5FF),
      destinations: const <Widget>[
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined, color: Colors.black54),
          label: 'Dashboard',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.apartment, color: Color(0xFF7E22CE)),
          icon: Icon(Icons.apartment_outlined, color: Colors.black54),
          label: 'Profile',
        ),
        NavigationDestination(
          icon: Icon(Icons.history, color: Colors.black54),
          label: 'History',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined, color: Colors.black54),
          label: 'Settings',
        ),
      ],
    );
  }
}