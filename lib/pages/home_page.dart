// ignore_for_file: prefer_const_constructors, deprecated_member_use

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktopOrWeb = screenWidth > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB), // Background luar abu-abu bersih khas Desktop
      body: Center(
        child: Container(
          width: isDesktopOrWeb ? 400 : double.infinity,
          height: isDesktopOrWeb ? 820 : double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF9FBFC),
            borderRadius: isDesktopOrWeb ? BorderRadius.circular(36) : BorderRadius.zero,
            boxShadow: isDesktopOrWeb ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 15),
              )
            ] : null,
          ),
          child: ClipRRect(
            borderRadius: isDesktopOrWeb ? BorderRadius.circular(36) : BorderRadius.zero,
            child: Scaffold(
              backgroundColor: const Color(0xFFF9FBFC),
              body: Column(
                children: [
                  // HEADER ATAS BIRU MELENGKUNG DI BAWAH
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(top: 40, bottom: 28, left: 20, right: 20),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2196F3),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          // PERBAIKAN UTAMA: Mengubah 'between' menjadi 'spaceBetween'
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Home',
                              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.logout, color: Colors.white),
                              onPressed: () async {
                                await FirebaseAuth.instance.signOut();
                                Fluttertoast.showToast(msg: "Berhasil keluar");
                              },
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        const CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, size: 55, color: Color(0xFF2196F3)),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Welcome, Admin3',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user?.email ?? "admin3@gmail.com",
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  // KONTEN UTAMA: NOTIFIKASI VERIFIKASI EMIL ORANYE
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9800),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              // PERBAIKAN UTAMA: Mengubah 'between' menjadi 'spaceBetween'
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.warning_amber_rounded, color: Colors.white, size: 20),
                                    SizedBox(width: 6),
                                    Text(
                                      'Email belum diverifikasi',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 13),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () => Fluttertoast.showToast(msg: "Link verifikasi terkirim!"),
                                  child: const Text(
                                    'Verifikasi',
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.underline, fontSize: 13),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}