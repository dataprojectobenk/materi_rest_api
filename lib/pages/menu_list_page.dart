import 'package:flutter/material.dart';
import 'package:materi_rest_api/pages/menu_detail_page.dart';
import 'package:materi_rest_api/pages/menu_form_page.dart';
import 'package:materi_rest_api/pages/order_form_page.dart';

class MenuListPage extends StatelessWidget {
  const MenuListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy sesuai data bawaan GET /menus pada API_DOCUMENTATION.md
    const List<Map<String, dynamic>> dummyMenus = [
      {
        'id': 1,
        'nama': 'Nasi Goreng Spesial',
        'harga': 15000,
        'kategori': 'Makanan',
        'deskripsi': 'Nasi goreng dengan telur mata sapi dan suwiran ayam',
        'foto_url': '/uploads/nasi-goreng.png',
        'tersedia': true,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
      {
        'id': 2,
        'nama': 'Mie Ayam Bakso',
        'harga': 14000,
        'kategori': 'Makanan',
        'deskripsi': 'Mie kenyal dengan topping ayam kecap dan bakso sapi',
        'foto_url': '/uploads/mie-ayam.png',
        'tersedia': true,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
      {
        'id': 3,
        'nama': 'Ayam Geprek Sambal Matah',
        'harga': 18000,
        'kategori': 'Makanan',
        'deskripsi': 'Ayam goreng krispi digeprek dengan sambal matah segar',
        'foto_url': '/uploads/ayam-geprek.png',
        'tersedia': true,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
      {
        'id': 4,
        'nama': 'Soto Ayam Lamongan',
        'harga': 15000,
        'kategori': 'Makanan',
        'deskripsi': 'Soto ayam kuah kuning gurih lengkap dengan koya',
        'foto_url': '/uploads/soto-ayam.png',
        'tersedia': true,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
      {
        'id': 5,
        'nama': 'Es Teh Manis',
        'harga': 5000,
        'kategori': 'Minuman',
        'deskripsi': 'Teh manis dingin segar pelepas dahaga',
        'foto_url': '/uploads/es-teh.png',
        'tersedia': true,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
      {
        'id': 6,
        'nama': 'Kopi Susu Gula Aren',
        'harga': 12000,
        'kategori': 'Minuman',
        'deskripsi': 'Perpaduan espresso, susu segar, dan gula aren',
        'foto_url': '/uploads/kopi-susu.png',
        'tersedia': false,
        'created_at': '2026-12-02T07:50:00Z',
        'updated_at': '2026-12-02T07:50:00Z',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Menu Kantin',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Buat Pesanan (POST /orders)',
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderFormPage(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Muat Ulang Menu (GET /menus)',
            icon: const Icon(Icons.refresh),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Kolom Pencarian (?search=...)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari menu... (contoh: nasi, ayam)',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Filter Kategori & Status (?kategori=...&tersedia=...)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Semua'),
                  selected: true,
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Makanan'),
                  selected: false,
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Minuman'),
                  selected: false,
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Tersedia Saja'),
                  selected: false,
                  onSelected: (value) {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Daftar Menu Dummy
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
              itemCount: dummyMenus.length,
              itemBuilder: (context, index) {
                final menu = dummyMenus[index];
                final bool tersedia = menu['tersedia'] as bool;
                final bool isMinuman = menu['kategori'] == 'Minuman';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MenuDetailPage(menu: menu),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Placeholder Foto Menu (nanti diganti Image.network('$baseUrl${menu['foto_url']}'))
                          Container(
                            width: 86,
                            height: 86,
                            decoration: BoxDecoration(
                              color: isMinuman
                                  ? Colors.teal.shade50
                                  : Colors.deepOrange.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  isMinuman
                                      ? Icons.local_cafe
                                      : Icons.fastfood,
                                  size: 36,
                                  color: isMinuman
                                      ? Colors.teal
                                      : Colors.deepOrange,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isMinuman ? 'Minuman' : 'Makanan',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: isMinuman
                                        ? Colors.teal.shade700
                                        : Colors.deepOrange.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Informasi Menu
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${menu['nama']}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: tersedia
                                            ? Colors.green.shade50
                                            : Colors.red.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        tersedia ? 'Tersedia' : 'Habis',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: tersedia
                                              ? Colors.green.shade700
                                              : Colors.red.shade700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${menu['deskripsi']}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade600,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Rp ${menu['harga']}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepOrange,
                                      ),
                                    ),
                                    Text(
                                      'ID: ${menu['id']}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey.shade500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MenuFormPage(isEdit: false),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Menu'),
      ),
    );
  }
}
