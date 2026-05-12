import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Melakukan perubahan data profil secara reaktif menggunakan Provider
    final profileProvider = context.watch<ProfileProvider>();
    final user = profileProvider.user;

    // Data Dummy Aktivitas Akademik Mahasiswa
    final List<Map<String, dynamic>> activities = [
      {
        'title': 'UTS Praktikum Pemrograman Mobile',
        'desc': 'Mengembangkan aplikasi profil menggunakan Flutter & Provider.',
        'time': 'Kamis, 14 Mei 2026  15:00 WIB',
        'type': 'Ujian',
        'status': 'Mendesak',
        'icon': Icons.mobile_friendly_rounded,
        'color': Colors.red.shade600,
      },
      {
        'title': 'Kuliah Umum Pemrograman Mobile',
        'desc': 'Pertemuan ke-7 Pengenalan UI Flutter dan Widget',
        'time': 'Besok, 08:00 WIB',
        'type': 'Kuliah',
        'status': 'Mendatang',
        'icon': Icons.flutter_dash_rounded,
        'color': Colors.amber.shade700,
      },
      {
        'title': 'Fix Mini Proyek Analisis Sentimen Dicoding Comunity',
        'desc': 'Memperbaiki Typhography and Component UI Design.',
        'time': '13 Mei 2026, 22:00 WIB',
        'type': 'Mini Project',
        'status': 'Mendatang',
        'icon': Icons.groups_rounded,
        'color': Colors.blue.shade600,
      },
      {
        'title': 'Project UTS Pemrograman Mobile',
        'desc': 'Penerapan Algoritma Shorting & Searching.',
        'time': 'Selesai kemarin',
        'type': 'Project UTS',
        'status': 'Selesai',
        'icon': Icons.code_rounded,
        'color': Colors.green.shade600,
      },
      {
        'title': 'Rancang Bangun Sistem Perizinan Santri',
        'desc': 'Perancangan sistem informasi perizinan berbasis Scan QR Code.',
        'time': 'Selesai 1 hari lalu',
        'type': 'Project Pondok Pesantren',
        'status': 'Selesai',
        'icon': Icons.qr_code_rounded,
        'color': Colors.green.shade600,
      },
    ];

    // Fungsi pembuat inisial nama untuk avatar
    String getInitials(String name) {
      List<String> names = name.split(" ");
      String initials = "";
      int numWords = names.length > 2 ? 2 : names.length;
      for (var i = 0; i < numWords; i++) {
        if (names[i].isNotEmpty) {
          initials += names[i][0].toUpperCase();
        }
      }
      return initials.isEmpty ? "?" : initials;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF311B92),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Selamat Datang 👋',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              user.name, // Nama terupdate otomatis dari state management!
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          // Avatar Profil Dinamis di Pojok Kanan Atas
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/profile'),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Color(0xFF5E35B1),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFFD1C4E9),
                child: Text(
                  getInitials(user.name),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5E35B1),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kartu Ringkasan Akademik 
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5E35B1), Color(0xFF3F51B5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5E35B1).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Ringkasan Akademik',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Aktif',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Mahasiswa Teknik Informatika Institut Teknologi Garut',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: Colors.white24, height: 1),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSummaryItem('IPK Saat Ini', '3.89'),
                      _buildSummaryItem('SKS Lulus', '112 SKS'),
                      _buildSummaryItem('Semester', 'Semester 6'),
                    ],
                  ),
                ],
              ),
            ),

            // Section Label
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Text(
                'Daftar Aktivitas & Jadwal Terdekat',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF311B92),
                ),
              ),
            ),

            // ListView data dummy aktivitas akademik
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final activity = activities[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: activity['color'].withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            activity['icon'],
                            color: activity['color'],
                            size: 24,
                          ),
                        ),
                        title: Text(
                          activity['title'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xFF263238),
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_month_outlined, size: 12, color: Colors.grey.shade600),
                              const SizedBox(width: 4),
                              Text(
                                activity['time'],
                                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: activity['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            activity['status'],
                            style: TextStyle(
                              color: activity['color'],
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 64, right: 16, bottom: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  activity['desc'],
                                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13, height: 1.4),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        'Kategori: ${activity['type']}',
                                        style: TextStyle(fontSize: 10, color: Colors.grey.shade800),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
