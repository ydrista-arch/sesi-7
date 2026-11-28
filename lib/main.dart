import 'package:flutter/material.dart';
import 'pages/colors.dart';
import 'pages/login.dart';

void main() {
  runApp(const AppKasirYDR());
}

class AppKasirYDR extends StatelessWidget {
  const AppKasirYDR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Kasir Yosef Darma Rista - ARN181-22191',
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

      routes: {
        'home': (context) {
          return Scaffold(body: Center(child: Text('Home')));
        },    
        'profil': (context) {
          return Scaffold(body: Center(child: Text('Profil')));
        },
      },

        home: LoginPage(),
        
    );
  }
}