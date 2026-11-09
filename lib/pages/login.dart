import 'package:flutter/material.dart';
import 'profile.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final namaKasirController = TextEditingController();
  final kodeKasirController = TextEditingController();

  @override
  void dispose() {
    namaKasirController.dispose();
    kodeKasirController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Kasir'), centerTitle: true,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            TextField(
              controller: namaKasirController,
              decoration: InputDecoration(hintText: 'Masukkan Nama Kasir')),
            TextField(
              controller: kodeKasirController,
              decoration: InputDecoration(hintText: 'Masukkan Kode Kasir'),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: () async {
                String namaInput = namaKasirController.text;
                String kodeInput = kodeKasirController.text;

                await Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (_) => ProfilePage(
                    namaKasir: namaInput, 
                    kodeKasir: kodeInput,
                  )),
                );
                namaKasirController.clear();
                kodeKasirController.clear();
            }, 
            child: Text('Masuk')),
          ],
        ),
      ),
    );
  }
}
