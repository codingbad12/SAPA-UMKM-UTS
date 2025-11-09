import 'package:flutter/material.dart';

class EditProductPage extends StatefulWidget {
  final Map<String, dynamic> product;
  
  const EditProductPage({super.key, required this.product});
  static const routeName = '/edit_product';

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _descriptionController;
  late TextEditingController _tagsController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _unitController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product['name'] ?? '');
    _categoryController = TextEditingController(text: widget.product['category'] ?? '');
    _descriptionController = TextEditingController(text: widget.product['desc'] ?? '');
    _tagsController = TextEditingController();
    _priceController = TextEditingController(text: widget.product['price']?.toString() ?? '0');
    _stockController = TextEditingController(text: widget.product['stock']?.toString().split(' ')[0] ?? '0');
    _unitController = TextEditingController(text: widget.product['stock']?.toString().split(' ')[1] ?? 'pcs');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produk berhasil diperbarui.')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Produk'),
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
              _buildTextField('Nama Produk *', 'Masukkan nama produk', controller: _nameController),
              _buildTextField('Kategori *', 'Lainnya', controller: _categoryController),
              _buildTextField('Deskripsi Produk *',
                  'Deskripsikan produk Anda secara detail', maxLines: 3, controller: _descriptionController),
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
                  Expanded(child: _buildTextField('Harga (Rp) *', '0', controller: _priceController)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildTextField('Stok *', '0', controller: _stockController)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildTextField('Satuan *', 'pcs', controller: _unitController)),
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
                    'Simpan Perubahan',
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

