import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import 'login.dart';
import '../main.dart';

class ProfilePage extends StatelessWidget {
  final String userEmail;
  const ProfilePage({super.key, required this.userEmail});

//* Tidak diperlukan lagi
//* Navigasi Halaman Shell (4 Tab) Utama dipindahkan ke login.dart
//* -------------------------------------------------------------- 

//@override
//  State<ProfilePage> createState() => _ProfilePageState();
//}
//
//class _ProfilePageState extends State<ProfilePage> {
//  int _selectedNavIndex = 3;
//
//  void _onNavTapped(int index) {
//    setState(() {
//      _selectedNavIndex = index;
//    });
//  }
//
//  void _keluarKeLogin() {
//    Navigator.pushReplacement(
//      context,
//      MaterialPageRoute(
//        builder: (context) => const LoginPage(),
//      ),
//    );
//  }
//
//@override
//  Widget build(BuildContext context) {
//    //* 4 tab utama untuk 4 ikon di bagian bawah layar */
//    final List<Widget> tabHalaman = [
//      const _HalamanTab(judul: 'Beranda'),
//      const _HalamanTab(judul: 'Kasir'),
//      const _HalamanTab(judul: 'Riwayat'),
//      _KontenUtamaProfil(
//        userEmail: widget.userEmail,
//        onKeluar: _keluarKeLogin,
//      ),
//    ];
//
//    return Scaffold(
//      body: IndexedStack(
//        index: _selectedNavIndex,
//        children: tabHalaman,
//      ),
//      bottomNavigationBar: BottomNavigationBar(
//        backgroundColor: AppColors.whiteColor,
//        currentIndex: _selectedNavIndex,
//        onTap: _onNavTapped,
//        type: BottomNavigationBarType.fixed,
//        items: const [ 
//          BottomNavigationBarItem(
//            icon: Icon(Icons.home),
//            label: 'Beranda',
//          ),
//          BottomNavigationBarItem(
//            icon: Icon(Icons.money),
//            label: 'Kasir',
//          ),
//          BottomNavigationBarItem(
//            icon: Icon(Icons.history),
//            label: 'Riwayat',
//          ),
//         BottomNavigationBarItem(
//            icon: Icon(Icons.person),
//            label: 'Profil',
//          ),
//        ],
//      ),
//    );
//  }
//}
//
//class _KontenUtamaProfil extends StatelessWidget {
//  final String emailPengguna;
//  final VoidCallback onKeluar;
//
//  const _KontenUtamaProfil({
//    required this.emailPengguna,
//    required this.onKeluar,
//  });

  @override
  Widget build(BuildContext context) {
    //** 5 menu dalam 1 kolom
    final List<_MenuProfil> daftarMenu = [
      _MenuProfil(
        judul: 'Ubah Profil',
        ikon: Icons.edit,
        tujuan: const _HalamanTujuanMenu(judulMenu: 'Ubah Profil'),
      ),
      _MenuProfil(
        judul: 'Perangkat Cetak',
        ikon: Icons.lock_outline,
        tujuan: const _HalamanTujuanMenu(judulMenu: 'Perangkat Cetak'),
      ),
      _MenuProfil(
        judul: 'Bahasa',
        ikon: Icons.receipt_long,
        tujuan: const _HalamanTujuanMenu(judulMenu: 'Bahasa'),
      ),
      _MenuProfil(
        judul: 'Informasi Aplikasi',
        ikon: Icons.account_balance_wallet,
        tujuan:
            const _HalamanTujuanMenu(judulMenu: 'Informasi Aplikasi'),
      ),
      _MenuProfil(
        judul: 'Layanan Pelanggan',
        ikon: Icons.help_outline,
        tujuan: const _HalamanTujuanMenu(judulMenu: 'Layanan Pelanggan'),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil',
          style: GoogleFonts.poppins(
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,                 
              fontSize: 14,               
          ),
        ),
          centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
           //** Gambar di atas dan di tengah + Email Pengguna*/
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 180,
                height: 100,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  //** Fallback ikon jika aset gambar belum didaftarkan */
                  return Icon(
                    Icons.storefront,
                    size: 200,
                    color: AppColors.blueColor,
                  );
                },
              ),
            ),
            Text(
              'Masuk sebagai: $userEmail',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),

            //* List 5 buah menu dalam 1 kolom */
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: daftarMenu.length,
              itemBuilder: (context, index) {
                final menu = daftarMenu[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Card(
                    color: AppColors.whiteColor,
                    surfaceTintColor: AppColors.whiteColor,
                    shadowColor: AppColors.whiteColor,
                    child: ListTile(
                      leading: Icon(menu.ikon),
                      title: Text(menu.judul),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => menu.tujuan),
                        );
                      },
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 12.0),

            //* Tombol keluar menuju halaman login
            OutlinedButton.icon(
              onPressed: () {
                PosStore.instance.clearCart();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },               
//                onKeluar();
//              },
              icon: Icon(Icons.logout, color: AppColors.redColor),
              label: Text(
                'Keluar ke Halaman Login',
                style: TextStyle(color: AppColors.redColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuProfil {
  final String judul;
  final IconData ikon;
  final Widget tujuan;

  const _MenuProfil({
    required this.judul,
    required this.ikon,
    required this.tujuan,
  });
}

class _HalamanTujuanMenu extends StatelessWidget {
  final String judulMenu;

  const _HalamanTujuanMenu({required this.judulMenu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(
                judulMenu,
                textAlign: TextAlign.left,
                style: GoogleFonts.poppins(
                    color: AppColors.blueColor,
                    fontWeight: FontWeight.w600,                 
                    fontSize: 14,               
                  ),
                ),
      ),
      body: Center(
        child: Text(
          'Selamat Datang di Halaman $judulMenu',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

//* Tidak diperlukan lagi
//* Navigasi Halaman Shell (4 Tab) Utama dipindahkan ke login.dart
//* -------------------------------------------------------------- 
//
//class _HalamanTab extends StatelessWidget {
//  final String judul;
//
//  const _HalamanTab({required this.judul});
//
//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      appBar: AppBar(title: Text(
//        judul,
//        style: GoogleFonts.poppins(
//              color: AppColors.blueColor,
//              fontWeight: FontWeight.w600,                 
//              fontSize: 14,               
//              ),       
//        ),
//      ),
//      body: Center(
//        child: Text(
//          'Selamat Datang di Halaman $judul',
//          style: const TextStyle(fontSize: 20),
//        ),       
//      ),
//    );
//  }
//}
  

