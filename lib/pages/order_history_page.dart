import 'package:flutter/material.dart';
import 'package:materi_rest_api/pages/order_form_page.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy riwayat pesanan sesuai struktur response GET /orders
    const List<Map<String, dynamic>> dummyOrders = [
      {
        'id': 1,
        'user_id': 1,
        'nama_pemesan': 'Andi Pratama',
        'nomor_meja': 12,
        'catatan': 'Sambal dipisah',
        'items': [
          {
            'menu_id': 1,
            'nama': 'Nasi Goreng Spesial',
            'harga': 15000,
            'jumlah': 2,
          },
          {
            'menu_id': 5,
            'nama': 'Es Teh Manis',
            'harga': 5000,
            'jumlah': 1,
          },
        ],
        'total_harga': 35000,
        'status': 'diproses',
        'created_at': '2026-12-02T08:05:00Z',
      },
      {
        'id': 2,
        'user_id': 1,
        'nama_pemesan': 'Mahasiswa Demo',
        'nomor_meja': 5,
        'catatan': 'Es dikurangi',
        'items': [
          {
            'menu_id': 3,
            'nama': 'Ayam Geprek Sambal Matah',
            'harga': 18000,
            'jumlah': 1,
          },
          {
            'menu_id': 5,
            'nama': 'Es Teh Manis',
            'harga': 5000,
            'jumlah': 1,
          },
        ],
        'total_harga': 23000,
        'status': 'selesai',
        'created_at': '2026-12-02T07:30:00Z',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Riwayat Pesanan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Buat Pesanan Baru',
            icon: const Icon(Icons.add_shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderFormPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyOrders.length,
        itemBuilder: (context, index) {
          final order = dummyOrders[index];
          final List<dynamic> items = order['items'] as List<dynamic>;
          final bool isDiproses = order['status'] == 'diproses';

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Order ID & Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pesanan #${order['id']}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDiproses
                              ? Colors.orange.shade50
                              : Colors.green.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${order['status']}'.toUpperCase(),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isDiproses
                                ? Colors.orange.shade800
                                : Colors.green.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Info Pemesan & Nomor Meja
                  Text(
                    'Pemesan: ${order['nama_pemesan']} • Meja ${order['nomor_meja']}',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Catatan: ${order['catatan']}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const Divider(height: 20),

                  // Rincian Item Pesanan
                  ...items.map((item) {
                    final int harga = item['harga'] as int;
                    final int jumlah = item['jumlah'] as int;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${jumlah}x ${item['nama']}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          Text(
                            'Rp ${harga * jumlah}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(height: 20),

                  // Tanggal & Total Harga
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${order['created_at']}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                      Text(
                        'Total: Rp ${order['total_harga']}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
