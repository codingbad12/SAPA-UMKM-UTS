import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AddProfileUmkmPage extends StatefulWidget {
  const AddProfileUmkmPage({super.key});
  static const routeName = '/add-profile-umkm';

  @override
  State<AddProfileUmkmPage> createState() => _AddProfileUmkmPageState();
}

class _AddProfileUmkmPageState extends State<AddProfileUmkmPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Data Pemilik (Owner Data) - sesuai dokumentasi
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _namaLengkapController = TextEditingController();
  final TextEditingController _npwpController = TextEditingController();
  final TextEditingController _alamatPemilikController = TextEditingController();
  
  // Data Usaha (Business Data) - sesuai dokumentasi
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _kodeKbliController = TextEditingController();
  final TextEditingController _sektorController = TextEditingController();
  final TextEditingController _estimasiModalController = TextEditingController();
  SkalaUsaha? _selectedSkalaUsaha;
  
  // Existing fields
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _provinceController = TextEditingController();
  final TextEditingController _nibController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  
  // Dokumen Pendukung
  File? _ktpImage;
  File? _skdDocument;
  final ImagePicker _picker = ImagePicker();

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      // Validate required documents
      if (_ktpImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Foto E-KTP wajib diupload'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      
      // In real app, save to backend
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil UMKM berhasil ditambahkan.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _nikController.dispose();
    _namaLengkapController.dispose();
    _npwpController.dispose();
    _alamatPemilikController.dispose();
    _nameController.dispose();
    _addressController.dispose();
    _kodeKbliController.dispose();
    _sektorController.dispose();
    _estimasiModalController.dispose();
    _descriptionController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    _provinceController.dispose();
    _nibController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  Future<void> _pickKtpImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _ktpImage = File(image.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error mengambil gambar: $e')),
      );
    }
  }

  Future<void> _pickSkdDocument() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _skdDocument = File(image.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error mengambil dokumen: $e')),
      );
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
          'Tambah Profil UMKM',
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
              
              // Data Pemilik (Owner Data) - sesuai dokumentasi
              const Text(
                'Data Pemilik',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Data sesuai dengan e-KTP',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'NIK (Nomor Induk Kependudukan) *',
                'Masukkan NIK sesuai e-KTP',
                controller: _nikController,
                required: true,
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                'Nama Lengkap Pemilik *',
                'Nama sesuai KTP',
                controller: _namaLengkapController,
                required: true,
              ),
              _buildTextField(
                'NPWP Pribadi *',
                'Nomor Pokok Wajib Pajak',
                controller: _npwpController,
                required: true,
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                'Alamat Pemilik *',
                'Sesuai domisili pribadi',
                controller: _alamatPemilikController,
                required: true,
                maxLines: 2,
              ),
              const SizedBox(height: 24),
              
              // Data Usaha (Business Data) - sesuai dokumentasi
              const Text(
                'Data Usaha',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'Nama Usaha *',
                'Nama brand atau toko Anda',
                controller: _nameController,
                required: true,
              ),
              _buildTextField(
                'Alamat Lokasi Usaha *',
                'Alamat tempat usaha beroperasi',
                controller: _addressController,
                required: true,
                maxLines: 2,
              ),
              _buildTextField(
                'Kode KBLI *',
                'Contoh: 10792 untuk Perdagangan Kebutuhan Pokok',
                controller: _kodeKbliController,
                required: true,
                keyboardType: TextInputType.number,
              ),
              _buildDropdownField(
                'Sektor Usaha *',
                'Pilih sektor usaha',
                controller: _sektorController,
                items: const ['Makanan & Minuman', 'Kerajinan', 'Jasa', 'Fashion', 'Teknologi', 'Pertanian', 'Lainnya'],
                required: true,
              ),
              _buildSkalaUsahaDropdown(),
              _buildTextField(
                'Estimasi Modal Usaha (Rp) *',
                'Nominal investasi yang dikeluarkan',
                controller: _estimasiModalController,
                required: true,
                keyboardType: TextInputType.number,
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
              _buildTextField(
                'Deskripsi Usaha',
                'Deskripsi singkat tentang usaha',
                controller: _descriptionController,
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              
              // Dokumen Pendukung - sesuai dokumentasi
              const Text(
                'Dokumen Pendukung',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Foto E-KTP *',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _buildDocumentUploader(
                'Upload Foto E-KTP',
                _ktpImage,
                _pickKtpImage,
                required: true,
              ),
              const SizedBox(height: 16),
              const Text(
                'Surat Keterangan Domisili (SKD)',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const Text(
                'Opsional (Tergantung Daerah)',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              _buildDocumentUploader(
                'Upload SKD',
                _skdDocument,
                _pickSkdDocument,
                required: false,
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

  Widget _buildDropdownField(
    String label,
    String hint, {
    required TextEditingController controller,
    required List<String> items,
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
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
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: (value) {
          controller.text = value ?? '';
        },
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Wajib diisi' : null
            : null,
      ),
    );
  }

  Widget _buildSkalaUsahaDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<SkalaUsaha>(
        decoration: InputDecoration(
          labelText: 'Skala Usaha *',
          hintText: 'Pilih skala usaha',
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
        value: _selectedSkalaUsaha,
        items: SkalaUsaha.values.map((skala) {
          String label;
          switch (skala) {
            case SkalaUsaha.mikro:
              label = 'Mikro';
              break;
            case SkalaUsaha.kecil:
              label = 'Kecil';
              break;
          }
          return DropdownMenuItem(
            value: skala,
            child: Text(label),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            _selectedSkalaUsaha = value;
          });
        },
        validator: (v) => v == null ? 'Wajib diisi' : null,
      ),
    );
  }

  Widget _buildDocumentUploader(
    String label,
    File? file,
    VoidCallback onTap, {
    bool required = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: required && file == null ? Colors.red : Colors.grey.shade300,
            width: required && file == null ? 2 : 1,
          ),
        ),
        child: file != null
            ? Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      file,
                      width: double.infinity,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          if (file == _ktpImage) {
                            _ktpImage = null;
                          } else {
                            _skdDocument = null;
                          }
                        });
                      },
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload, size: 48, color: Colors.grey[400]),
                  const SizedBox(height: 12),
                  Text(
                    label,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap untuk memilih file',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ),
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
        child: Column(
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
      ),
    );
  }
}

