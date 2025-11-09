import 'package:flutter/material.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  static const routeName = '/add_product';

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tagsController = TextEditingController();

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produk disimpan (dummy).')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Produk'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Informasi Dasar',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildTextField('Nama Produk *', 'Masukkan nama produk'),
              _buildTextField('Kategori *', 'Lainnya'),
              _buildTextField('Deskripsi Produk *',
                  'Deskripsikan produk Anda secara detail', maxLines: 3),
              _buildTextField(
                'Tags (pisahkan dengan koma)',
                'contoh: murah, berkualitas, terlaris',
                controller: _tagsController,
              ),
              const SizedBox(height: 20),
              const Text('Harga & Stok',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: _buildTextField('Harga (Rp) *', '0')),
                  const SizedBox(width: 8),
                  Expanded(child: _buildTextField('Stok *', '0')),
                  const SizedBox(width: 8),
                  Expanded(child: _buildTextField('Satuan *', 'pcs')),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Foto Produk',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildPhotoUploader(),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Simpan Produk',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint,
      {int maxLines = 1, TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.grey)),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
        validator: (v) {
          if (label.contains('*')) {
            return v == null || v.isEmpty ? 'Wajib diisi' : null;
          }
          return null;
        },
      ),
    );
  }

  Widget _buildPhotoUploader() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.add_photo_alternate_outlined, size: 40, color: Colors.grey),
            SizedBox(height: 8),
            Text('Tambah Foto (maks 5 foto, max 5MB/foto)',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
