import 'package:flutter/material.dart';

class MenuFormPage extends StatelessWidget {
  final bool isEdit;
  final Map<String, dynamic>? menu;

  const MenuFormPage({
    super.key,
    this.isEdit = false,
    this.menu,
  });

  @override
  Widget build(BuildContext context) {
    // Data dummy saat mode edit (PUT /menus/{id})
    final Map<String, dynamic> data = menu ??
        const {
          'id': 1,
          'nama': 'Nasi Goreng Spesial',
          'harga': 15000,
          'kategori': 'Makanan',
          'deskripsi': 'Nasi goreng dengan telur mata sapi dan suwiran ayam',
          'foto_url': '/uploads/nasi-goreng.png',
          'tersedia': true,
        };

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Menu' : 'Tambah Menu Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Area Upload Foto (POST /upload atau multipart/form-data di POST/PUT /menus)
            const Text(
              'Foto Menu',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 140,
                    decoration: BoxDecoration(
                      color: Colors.deepOrange.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.image_outlined,
                          size: 48,
                          color: Colors.deepOrange,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isEdit
                              ? '${data['foto_url']}'
                              : 'Preview foto menu (maks 5 MB)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Pilih & Upload Foto (POST /upload)'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Nama Menu
            const Text(
              'Nama Menu',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: isEdit ? '${data['nama']}' : '',
              decoration: InputDecoration(
                hintText: 'Contoh: Bakso Urat',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Harga Menu
            const Text(
              'Harga (Rp)',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: isEdit ? '${data['harga']}' : '',
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Contoh: 16000',
                prefixText: 'Rp ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Kategori Menu
            const Text(
              'Kategori',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: isEdit ? '${data['kategori']}' : 'Makanan',
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'Makanan', child: Text('Makanan')),
                DropdownMenuItem(value: 'Minuman', child: Text('Minuman')),
              ],
              onChanged: (value) {},
            ),
            const SizedBox(height: 16),

            // Deskripsi Menu
            const Text(
              'Deskripsi',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: isEdit ? '${data['deskripsi']}' : '',
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Contoh: Bakso daging sapi kuah kaldu',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Switch Status Tersedia
            Card(
              elevation: 0,
              color: Colors.grey.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: SwitchListTile(
                title: const Text(
                  'Menu Tersedia',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Aktifkan jika stok menu masih tersedia'),
                value: isEdit ? (data['tersedia'] as bool) : true,
                onChanged: (value) {},
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Simpan -> nanti dihubungkan ke POST /menus atau PUT /menus/{id}
            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  isEdit ? 'Simpan Perubahan (PUT)' : 'Simpan Menu (POST)',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
