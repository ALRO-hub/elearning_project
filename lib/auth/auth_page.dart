import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import '../pages/home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        // Mendengarkan perubahan status autentikasi dari Firebase
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          
          // 1. PERBAIKAN: Tangani kondisi saat Firebase sedang memproses/memuat data status login
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(), // Menampilkan indikator loading bulat
            );
          }

          // 2. Jika data user ada (sudah login), arahkan ke HomePage
          if (snapshot.hasData) {
            return const HomePage();
          } 
          
          // 3. Jika tidak ada data user (belum login), arahkan ke LoginPage
          else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}