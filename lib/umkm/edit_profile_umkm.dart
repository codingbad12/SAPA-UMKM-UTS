import 'package:flutter/material.dart';
import '../models/models.dart';

class EditProfileUmkmPage extends StatefulWidget {
  final Usaha usaha;
  
  const EditProfileUmkmPage({super.key, required this.usaha});
  static const routeName = '/edit-profile-umkm';

  @override
  State<EditProfileUmkmPage> createState() => _EditProfileUmkmPageState();
}

class _EditProfileUmkmPageState extends State<EditProfileUmkmPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _descriptionController;
  late TextEditingController _addressController;
  late TextEditingController _cityController;
  late TextEditingController _postalCodeController;
  late TextEditingController _provinceController;
  late TextEditingController _nibController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _websiteController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.usaha.name);
    _categoryController = TextEditingController(text: widget.usaha.category);
    _descriptionController = TextEditingController(text: widget.usaha.description);
    _addressController = TextEditingController(text: widget.usaha.fullAddress);
    _cityController = TextEditingController(text: widget.usaha.city);
    _postalCodeController = TextEditingController(text: widget.usaha.postalCode);
    _provinceController = TextEditingController(text: widget.usaha.province);
    _nibController = TextEditingController(text: widget.usaha.nib);
    _phoneController = TextEditingController(text: widget.usaha.phone);
    _emailController = TextEditingController(text: widget.usaha.email);
    _websiteController = TextEditingController(text: widget.usaha.website ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    _provinceController.dispose();
    _nibController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil UMKM berhasil diperbarui.')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          label: const Text(''),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
        ),
        title: const Text(
          'Edit Profil UMKM',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profil UMKM',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              
              // Informasi Dasar Usaha
              const Text(
                'Informasi Dasar Usaha',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'Nama Usaha *',
                'Masukkan nama usaha',
                controller: _nameController,
                required: true,
              ),
              _buildTextField(
                'Jenis Usaha *',
                'Pilih jenis usaha',
                controller: _categoryController,
                required: true,
              ),
              _buildTextField(
                'Deskripsi Usaha',
                'Deskripsi singkat tentang usaha',
                controller: _descriptionController,
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              
              // Alamat Usaha
              const Text(
                'Alamat Usaha',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'Alamat Lengkap *',
                'Jalan, No, RT/RW, Kelurahan',
                controller: _addressController,
                required: true,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      'Kota *',
                      'Nama kota',
                      controller: _cityController,
                      required: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      'Kode Pos *',
                      '12345',
                      controller: _postalCodeController,
                      required: true,
                    ),
                  ),
                ],
              ),
              _buildTextField(
                'Provinsi *',
                'Nama provinsi',
                controller: _provinceController,
                required: true,
              ),
              const SizedBox(height: 24),
              
              // Foto/Logo Usaha
              const Text(
                'Foto/Logo Usaha',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Logo atau Foto Usaha',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              _buildPhotoUploader(),
              const SizedBox(height: 24),
              
              // Data Legal & Kontak
              const Text(
                'Data Legal & Kontak',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'NIB (Nomor Induk Berusaha) *',
                '1234567890123',
                controller: _nibController,
                required: true,
              ),
              _buildTextField(
                'Nomor Kontak *',
                '+62 812 3456 7890',
                controller: _phoneController,
                required: true,
              ),
              _buildTextField(
                'Email',
                'email@domain.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              _buildTextField(
                'Website',
                'https://website-usaha.com',
                controller: _websiteController,
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 32),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(168, 230, 207, 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    minimumSize: const Size(48, 48),
                  ),
                  child: const Text(
                    'Simpan Profil',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    String hint, {
    required TextEditingController controller,
    int maxLines = 1,
    bool required = false,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Wajib diisi' : null
            : null,
      ),
    );
  }

  Widget _buildPhotoUploader() {
    return InkWell(
      onTap: () {
        // TODO: Implement photo picker
      },
      child: Container(
        width: double.infinity,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Stack(
          children: [
            if (widget.usaha.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.usaha.imageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox();
                  },
                ),
              ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.cloud_upload, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'Upload logo atau foto usaha',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 4),
                Text(
                  'Tap untuk memilih foto',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

