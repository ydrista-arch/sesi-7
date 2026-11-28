import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

//void main() {
//  runApp(const ProfilePage(email: '', password: ''));
//}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.email, required this.password});

  final String email;
  final String password;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
//      title: 'Halaman Profil',
//      theme: ThemeData(
//        colorSchemeSeed: AppColors.whiteColor,
//        scaffoldBackgroundColor: AppColors.whiteColor,       
//        useMaterial3: true,
//      ),
      home: PageShell(
        email: email,
        password: password,
      ),
    );
  }
}

//** PageShell untuk menampung 4 ikon navigasi di bawah layar */
class PageShell extends StatefulWidget {
  const PageShell({
    super.key,
    required this.email,
    required this.password,
  });

  final String email;
  final String password;

  @override
  State<PageShell> createState() => _PageShellState();
}

class _PageShellState extends State<PageShell> {
  int _selectedNavIndex = 3;

  List<Widget> get _pageNavigasiBawah => [
    const _PageTabTujuan(judul: 'Halaman Beranda'),
    const _PageTabTujuan(judul: 'Halaman Riwayat'),
    const _PageTabTujuan(judul: 'Halaman Notifikasi'),
    _PageProfilMenu(email: widget.email, password: widget.password),
  ];

  void _onNavTapped(int index) {
    setState(() {
      _selectedNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedNavIndex,
        children: _pageNavigasiBawah,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        onTap: _onNavTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

//** Halaman Profil: Gambar di atas & tengah, Email & Nama Santri di bawahnya, */
//** 5 menu (1 kolom x 5 baris), dan tombol keluar */
class _PageProfilMenu extends StatelessWidget {
  const _PageProfilMenu({required this.email, required this.password});

  final String email;
  final String password;

  Future<void> _konfirmasiKeluar(BuildContext context) async {
    final bool? keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar Aplikasi'),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (keluar == true) {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<_ItemMenu> daftarMenu = [
      _ItemMenu(
        judul: 'Ubah Profil',
        ikon: Icons.point_of_sale,
        warna: AppColors.blueColor,
        tujuan: const _PageDetailMenu(judulMenu: 'Ubah Profil'),
      ),
      _ItemMenu(
        judul: 'Perangkat Cetak',
        ikon: Icons.inventory_2,
        warna: AppColors.greenColor,
        tujuan: const _PageDetailMenu(judulMenu: 'Perangkat Cetak'),
      ),
      _ItemMenu(
        judul: 'Bahasa',
        ikon: Icons.people,
        warna: AppColors.orangeColor,
        tujuan: const _PageDetailMenu(judulMenu: 'Bahasa'),
      ),
      _ItemMenu(
        judul: 'Informasi Aplikasi',
        ikon: Icons.bar_chart,
        warna: AppColors.purpleColor,
        tujuan: const _PageDetailMenu(judulMenu: 'Informasi Aplikasi'),
      ),
      _ItemMenu(
        judul: 'Layanan Pelanggan',
        ikon: Icons.fact_check,
        warna: AppColors.redColor,
        tujuan: const _PageDetailMenu(judulMenu: 'Layanan Pelanggan'),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil',
          style: GoogleFonts.poppins(
            color: AppColors.blueColor, 
            fontSize: 12, 
            fontWeight: FontWeight.bold,
          ),            
        ),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () => _konfirmasiKeluar(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            //** Gambar di atas dan di tengah */
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 100,
                height: 100,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  //** Fallback ikon jika aset gambar belum didaftarkan */
                  return Icon(
                    Icons.storefront,
                    size: 100,
                    color: AppColors.blueColor,
                  );
                },
              ),
            ),
//            const SizedBox(height: 8),

            //** Email dan Nama Santri di bawah Gambar (rata tengah) */
               const SizedBox(height: 8),
               Text(
                '$email', 
                style: GoogleFonts.poppins(
                  color: AppColors.blueColor, 
                  fontSize: 12, 
                  fontWeight: FontWeight.bold
                  )
                ),
               const SizedBox(height: 8),
               Text(
                '$password', 
                style: GoogleFonts.poppins(
                  color: AppColors.blueColor, 
                  fontSize: 12, 
                  fontWeight: FontWeight.bold
                  )
                ),
            const SizedBox(height: 16),

            //** Tata letak 5 menu: 1 kolom x 5 baris */
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: daftarMenu.length,
              itemBuilder: (context, index) {
                final menu = daftarMenu[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Card(
                    elevation: 1.5,
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      leading: Icon(menu.ikon, color: menu.warna),
                      title: Text(
                        menu.judul,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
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

            const SizedBox(height: 8),

            //** Tombol keluar aplikasi */
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _konfirmasiKeluar(context),
                icon: Icon(Icons.exit_to_app, color: AppColors.redColor),
                label: Text(
                  'Keluar Aplikasi',
                  style: TextStyle(color: AppColors.redColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemMenu {
  final String judul;
  final IconData ikon;
  final Color warna;
  final Widget tujuan;

  const _ItemMenu({
    required this.judul,
    required this.ikon,
    required this.warna,
    required this.tujuan,
  });
}

class _PageDetailMenu extends StatelessWidget {
  final String judulMenu;

  const _PageDetailMenu({required this.judulMenu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(
        judulMenu,
        style: GoogleFonts.poppins(
            color: AppColors.blueColor, 
            fontSize: 12, 
            fontWeight: FontWeight.bold,
          ),       
        ),
        ),
      body: Center(
        child: Text(
          'Selamat datang di $judulMenu',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

class _PageTabTujuan extends StatelessWidget {
  final String judul;

  const _PageTabTujuan({required this.judul});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(
        judul,
        style: GoogleFonts.poppins(
          color: AppColors.blueColor, 
          fontSize: 12, 
          fontWeight: FontWeight.bold,
        ),               
      ),
      ),
      body: Center(
        child: Text(
          judul,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}