import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this._email, required this._password});

  final String _email;
  final String _password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil'), centerTitle: false),
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Text('Selamat Datang!', style: const TextStyle(fontSize: 24, color: Colors.blue, fontWeight: FontWeight.bold)),
               const SizedBox(height: 16),
               Text('Email: $_email', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
               const SizedBox(height: 8),
               Text('Kode: $_password', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
               const Spacer(),
               SizedBox(
                 width: double.infinity,
                 child: ElevatedButton(
                   onPressed: () {
                      Navigator.pop(context);
                   },
                 child: Text('Kembali Ke Login'),
                 ),
              ),
            ],
          ),  
      ),  
    );
  }
}