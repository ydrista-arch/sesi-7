import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/colors.dart';
import 'pages/login.dart';
import 'providers/cart_provider.dart';

//**----------------------------------------------------------------------------------- */
//** Sesi 7 - Instruksi 3                                                               */
//** Bungkus widget utama aplikasi Anda di main.dart menggunakan ChangeNotifierProvider */
//**----------------------------------------------------------------------------------- */

//** Inisialisasi provider di tingkat paling atas aplikasi */
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const AppKasirYDR(),
    ),
  );
}

class AppKasirYDR extends StatelessWidget {
  const AppKasirYDR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppKasir Yosef Darma Rista - ARN181-22191',
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: AppColors.tealColor,     
        scaffoldBackgroundColor: AppColors.whiteColor,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.whiteColor),
        inputDecorationTheme: InputDecorationThemeData(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
          ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),
      ),
      home: const LoginPage(),        
    );
  }
}
