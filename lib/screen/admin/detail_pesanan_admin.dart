import 'package:flutter/material.dart';

class DetailPesananAdmin extends StatelessWidget {
  const DetailPesananAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Detail Pesanan',
          style: TextStyle(color: Colors.black),
        ),
      ),
      backgroundColor: Colors.grey[300],
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOrderCard(
            service: 'Tambal Ban Dalam (Motor)',
            id: '1007',
            user: 'Bapak Gani',
            location: 'Makam Pahlawan Tanjung',
            time: '12.00 WIB',
            total: '15.000',
            payment: 'CASH',
          ),
          const SizedBox(height: 16),
          _buildOrderCard(
            service: 'Isi Angin (Motor)',
            id: '1008',
            user: 'Bang Fajar',
            location: 'Pasar Wage Purwokerto',
            time: '11.00 WIB',
            total: '5.000',
            payment: 'CASH',
          ),
          const SizedBox(height: 16),
          _buildOrderCard(
            service: 'Tambal Ban Luar (Mobil)',
            id: '1020',
            user: 'Ucha Dimas',
            location: 'Stasiun Purwokerto',
            time: '12.30 WIB',
            total: '235.000',
            payment: 'DANA',
            note: 'Titip Pembelian Barang 1 Ban Luar',
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard({
    required String service,
    required String id,
    required String user,
    required String location,
    required String time,
    required String total,
    required String payment,
    String? note,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/logo pmo.png',
                  width: 35,
                  height: 35,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('ID Pesanan : $id'),
                      Text('User : $user'),
                      Text(location),
                      Text(time),
                    ],
                  ),
                ),
              ],
            ),
            if (note != null) ...[
              const SizedBox(height: 8),
              Text(
                'Catatan : $note',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total : $total ($payment)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    const Text(
                      'Selesai',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.green,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        // Fungsi hapus pesanan
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
