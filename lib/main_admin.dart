import 'package:flutter/material.dart';
import 'package:flutter_tambal_ban_online/screen/admin/login_admin.dart';
import 'package:flutter_tambal_ban_online/screen/admin/halaman_admin.dart';
import 'package:flutter_tambal_ban_online/screen/admin/detail_pesanan_admin.dart';
import 'package:flutter_tambal_ban_online/screen/admin/halaman_bukti_transaksi_admin.dart';

void main() {
  runApp(const MyAppAdmin());
}

class MyAppAdmin extends StatelessWidget {
  const MyAppAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginAdminPage(),
        '/halaman_admin': (context) => HalamanAdmin(),
        '/detail_pesanan_admin': (context) => DetailPesananAdmin(),
        '/halaman_bukti_transaksi_admin':
            (context) => HalamanBuktiTransaksiAdmin(),
      },
    );
  }
}
