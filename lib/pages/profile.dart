import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.namaKasir, required this.kodeKasir});

  final String namaKasir;
  final String kodeKasir;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halaman Utama Kasir'), centerTitle: true),
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Text('Selamat Datang!', style: const TextStyle(fontSize: 24, color: Colors.blue, fontWeight: FontWeight.bold)),
               const SizedBox(height: 16),
               Text('Nama: $namaKasir', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
               const SizedBox(height: 8),
               Text('Kode: $kodeKasir', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
               const Spacer(),
               SizedBox(
                 width: double.infinity,
                 child: ElevatedButton(
                   onPressed: () {
                      Navigator.pop(context);
                   },
                 child: Text('Kembali Ke Login Kasir'),
                 ),
              ),
            ],
          ),  
      ),  
    );
  }
}