import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _konfirmasiPasswordController = TextEditingController();
  bool _setujuKebijakan = false;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _konfirmasiPasswordController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pendaftaran berhasil! Silakan login.'),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Daftar Akun Baru',
          textAlign: TextAlign.left,
          style: GoogleFonts.poppins(
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),         
          ),
        centerTitle: false,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 2,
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
              'Hi, Buat akun baru',
              textAlign: TextAlign.left,
              style: GoogleFonts.poppins(
                color: AppColors.blackColor,
                fontSize: 11,
              ),
            ),
 
            //** Gambar di atas dan di tengah */
            Center(
              child: Image.asset(
                'assets/images/akunbaru.png',
                width: 213,
                height: 165,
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

            //* Form isian: Nama, Email, Password, dan Konfirmasi Password */
            const SizedBox(height: 12.0),
            TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama lengkap wajib diisi';
                  }
                  return null;
                },
            ),
            const SizedBox(height: 12.0),
            TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email wajib diisi';
                  }
                  if (!value.contains('@')) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
            ),
            const SizedBox(height: 12.0),
            TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password wajib diisi';
                  }
                  if (value.length < 6) {
                    return 'Password minimal 6 karakter';
                  }
                  return null;
                },
            ),
            const SizedBox(height: 12.0),
            TextFormField(
                controller: _konfirmasiPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Konfirmasi Password',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Konfirmasi password wajib diisi';
                  }
                  if (value != _passwordController.text) {
                    return 'Konfirmasi password tidak sama';
                  }
                  return null;
                },
            ),

            //** Checkbox Syarat dan Kebijakan */
            Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Checkbox(
                    value: _setujuKebijakan,
                    onChanged: (bool? nilaiBaru) {
                      setState(() {
                        _setujuKebijakan = nilaiBaru ?? false;
                        }
                      );
                    },
                  ),
                  const SizedBox(width: 4.0),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _setujuKebijakan = !_setujuKebijakan;
                          }
                        );
                      },
                    child: const Text(
                      'Dengan menekan Daftar anda setuju dengan Syarat dan Kebijakan kami',
                      style: TextStyle(fontSize: 12.0),
                      ),
                    ),
                  ),
                ],
            ),

            const SizedBox(height: 16.0),
            ElevatedButton(
                onPressed: _submitRegister,
                child: const Text('Daftar'),
            ),
            const SizedBox(height: 12.0),

            //** Navigasi Tulisan "Sudah Punya akun? + Masuk" */
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sudah punya akun?',
                  style: GoogleFonts.poppins(
                      color: AppColors.blackColor, 
                      fontSize: 12,                
                  ),                            
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                  'Masuk',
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
      ),
    );
  }
}