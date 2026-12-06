import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import '../main.dart';
import 'home.dart';
import 'catalog.dart';
import 'history.dart';
import 'profile.dart';
import 'register.dart';
import 'cart.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Format email tidak valid';
    }   
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    
    if (password.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (password.length < 6) {
      return 'Password harus memiliki minimal 6 karakter';
    }
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*\d).+$');
    if (!passwordRegex.hasMatch(password)) {
      return 'Gunakan minimal 1 huruf besar dan 1 angka';
    }
    return null;
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final emailInput = _emailController.text.trim();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login berhasil untuk $emailInput')),
      );
      
      //** Navigasi ke Halaman Shell (4 Tab) Utama */
      //** Pada Tugas Sesi 5, Halaman Shell (4 Tab) di tulis di profile.dart */
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context) => MainShellPage(userEmail: emailInput),
        ),
      );
      _emailController.clear();
      _passwordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Text(
              'Selamat Datang',
              textAlign: TextAlign.left,
              style: GoogleFonts.poppins(
                color: AppColors.blueColor,
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
            ),

            Text(
              'Hi, Silahkan masuk untuk melanjutkan',
              textAlign: TextAlign.left,
              style: GoogleFonts.poppins(
                color: AppColors.blackColor,
                fontSize: 11,
              ),
            ),
            Image.network(
              'https://png.pngtree.com/png-vector/20220419/ourmid/pngtree-cyber-security-concept-in-3d-isometric-outline-design-user-uses-secure-png-image_4549350.png',
              width: 213,
              height: 165,
              fit: BoxFit.contain,
            ),

            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const[AutofillHints.email],
              decoration: const InputDecoration(
                hintText: 'nama@contoh.com',
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                ),
              ),
              validator: _validateEmail,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              decoration: InputDecoration(
                hintText: 'Minimal 6 karakter',
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outlined),
                border: const OutlineInputBorder(
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
              validator: _validatePassword,
            ),

            //** Navigasi Tulisan "Lupa Password?" */
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HalamanLupaPassword(),
                    ),
                  );
                },
                child: Text(
                  'Lupa Password?',
                  style: GoogleFonts.poppins(
                      color: AppColors.blackColor, 
                      fontSize: 12,    
                  ),                
                  ),
              ),
            ),

            const SizedBox(height: 16),
            
            //* Tombol ElevatedButton "Masuk" */
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Masuk')
            ),
 
            //** Navigasi Tulisan "Belum Punya akun? + Daftar" */
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Belum punya akun?',
                  style: GoogleFonts.poppins(
                      color: AppColors.blackColor, 
                      fontSize: 12,                
                  ),                            
                ),
                TextButton(
                  onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterPage(),
                    ),
                  );
                  },
                child: Text(
                  'Daftar',
                  style: GoogleFonts.poppins(
                      color: AppColors.blueColor, 
                      fontSize: 12, 
                      fontWeight: FontWeight.bold,                        
                  ),                 
                ),
                ),
              ],
            ),
          ],
        ),
      ),
    )
    );
  }
}

//** Halaman Lupa Password */

class HalamanLupaPassword extends StatelessWidget {
  const HalamanLupaPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Lupa Password',
          style: GoogleFonts.poppins(
            color: AppColors.blueColor, 
            fontSize: 12, 
            fontWeight: FontWeight.bold,                        
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Masukkan email Anda untuk menerima tautan reset password.',
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email Terdaftar',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Kirim Permintaan'),
            ),
          ],
        ),
      ),
    );
  }
}

//** Halaman Shell (4 Tab) Utama                                        */
//** Pada Tugas Sesi 5, Halaman Shell (4 Tab) di tulis di profile.dart  */
//** Pada Sesi 6 ini Penulisan lebih distrukturkan, dipindahkan ke login.dart */

class MainShellPage extends StatefulWidget {
  final String userEmail;

  const MainShellPage({
    super.key,
    required this.userEmail,
  });

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;

  void _pindahKeTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        userEmail: widget.userEmail,
        onSelectTab: _pindahKeTab,
      ),
      const CatalogPage(),
      const HistoryPage(),
      ProfilePage(userEmail: widget.userEmail),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      floatingActionButton: ListenableBuilder(
        listenable: PosStore.instance,
        builder: (context, _) {
          final count = PosStore.instance.totalItemCount;
          return FloatingActionButton(
            tooltip: 'Keranjang Belanja',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
            child: Badge(
              isLabelVisible: count > 0,
              label: Text(
                '$count',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              child: const Icon(Icons.shopping_cart),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _pindahKeTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Catalog',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}