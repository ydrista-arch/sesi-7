import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login.dart';
import '../providers/cart_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class ProfilePage extends StatelessWidget {
  final String userEmail;
  const ProfilePage({super.key, required this.userEmail});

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
                context.read<CartProvider>().clearCart();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },               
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
