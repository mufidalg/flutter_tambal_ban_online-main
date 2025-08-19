import 'package:flutter/material.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_login.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_sign-up.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_utama.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_order.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_pesanan.dart';
import 'package:flutter_tambal_ban_online/screen/halaman_profile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Tambal Ban',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/sign-up': (context) => SignUpPage(),
        '/utama': (context) => HomePage(),
        '/order': (context) => OrderPage(),
        '/pesanan': (context) => HalamanPesanan(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
