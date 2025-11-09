import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class PermitApplicationPage extends StatefulWidget {
  final PermitType? initialType;
  final String? usahaId;
  
  const PermitApplicationPage({
    super.key,
    this.initialType,
    this.usahaId,
  });
  
  static const routeName = '/permit-application';

  @override
  State<PermitApplicationPage> createState() => _PermitApplicationPageState();
}

class _PermitApplicationPageState extends State<PermitApplicationPage> {
  final _formKey = GlobalKey<FormState>();
  PermitType _selectedType = PermitType.nib;
  final TextEditingController _usahaIdController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final Map<String, TextEditingController> _additionalFields = {};
  List<File> _attachments = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (widget.initialType != null) {
      _selectedType = widget.initialType!;
    }
    if (widget.usahaId != null) {
      _usahaIdController.text = widget.usahaId!;
    }
    _initializeAdditionalFields();
  }

  void _initializeAdditionalFields() {
    switch (_selectedType) {
      case PermitType.nib:
        _additionalFields['namaUsaha'] = TextEditingController();
        _additionalFields['alamatUsaha'] = TextEditingController();
        _additionalFields['kodeKbli'] = TextEditingController();
        break;
      case PermitType.brand:
        _additionalFields['namaMerek'] = TextEditingController();
        _additionalFields['kelasMerek'] = TextEditingController();
        _additionalFields['deskripsiMerek'] = TextEditingController();
        break;
      case PermitType.halal:
        _additionalFields['namaProduk'] = TextEditingController();
        _additionalFields['bahanBaku'] = TextEditingController();
        break;
      case PermitType.sni:
        _additionalFields['namaProduk'] = TextEditingController();
        _additionalFields['standarSNI'] = TextEditingController();
        break;
      case PermitType.other:
        _additionalFields['jenisSertifikasi'] = TextEditingController();
        _additionalFields['deskripsi'] = TextEditingController();
        break;
    }
  }

  @override
  void dispose() {
    _usahaIdController.dispose();
    _notesController.dispose();
    for (var controller in _additionalFields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _attachments.add(File(image.path));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error mengambil gambar: $e')),
      );
    }
  }

  void _removeAttachment(int index) {
    setState(() {
      _attachments.removeAt(index);
    });
  }

  void _submitApplication() {
    if (_formKey.currentState!.validate()) {
      // In real app, submit to backend
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengajuan izin berhasil dikirim'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengajuan Izin'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Jenis Izin',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<PermitType>(
                value: _selectedType,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                items: PermitType.values.map((type) {
                  String label;
                  switch (type) {
                    case PermitType.nib:
                      label = 'Izin Usaha (NIB)';
                      break;
                    case PermitType.brand:
                      label = 'Registrasi Merek';
                      break;
                    case PermitType.halal:
                      label = 'Sertifikasi Halal';
                      break;
                    case PermitType.sni:
                      label = 'Sertifikasi SNI';
                      break;
                    case PermitType.other:
                      label = 'Sertifikasi Lainnya';
                      break;
                  }
                  return DropdownMenuItem(
                    value: type,
                    child: Text(label),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedType = value;
                      _additionalFields.clear();
                      _initializeAdditionalFields();
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              _buildTextField(
                'ID Usaha *',
                'Masukkan ID usaha',
                controller: _usahaIdController,
                required: true,
              ),
              ..._buildAdditionalFields(),
              const SizedBox(height: 16),
              const Text(
                'Catatan (Opsional)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Tambahkan catatan jika diperlukan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Dokumen Pendukung',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._attachments.asMap().entries.map((entry) {
                    return Chip(
                      label: Text('Dokumen ${entry.key + 1}'),
                      onDeleted: () => _removeAttachment(entry.key),
                      deleteIcon: const Icon(Icons.close, size: 18),
                    );
                  }).toList(),
                  ActionChip(
                    avatar: const Icon(Icons.add),
                    label: const Text('Tambah Dokumen'),
                    onPressed: _pickImage,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitApplication,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA8E6CF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Ajukan Izin',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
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

  List<Widget> _buildAdditionalFields() {
    List<Widget> fields = [];
    
    switch (_selectedType) {
      case PermitType.nib:
        fields.addAll([
          _buildTextField(
            'Nama Usaha *',
            'Masukkan nama usaha',
            controller: _additionalFields['namaUsaha']!,
            required: true,
          ),
          _buildTextField(
            'Alamat Usaha *',
            'Masukkan alamat lengkap',
            controller: _additionalFields['alamatUsaha']!,
            required: true,
            maxLines: 2,
          ),
          _buildTextField(
            'Kode KBLI *',
            'Contoh: 10792',
            controller: _additionalFields['kodeKbli']!,
            required: true,
          ),
        ]);
        break;
      case PermitType.brand:
        fields.addAll([
          _buildTextField(
            'Nama Merek *',
            'Masukkan nama merek',
            controller: _additionalFields['namaMerek']!,
            required: true,
          ),
          _buildTextField(
            'Kelas Merek *',
            'Contoh: Kelas 25 (Pakaian)',
            controller: _additionalFields['kelasMerek']!,
            required: true,
          ),
          _buildTextField(
            'Deskripsi Merek',
            'Deskripsi singkat tentang merek',
            controller: _additionalFields['deskripsiMerek']!,
            maxLines: 3,
          ),
        ]);
        break;
      case PermitType.halal:
        fields.addAll([
          _buildTextField(
            'Nama Produk *',
            'Masukkan nama produk',
            controller: _additionalFields['namaProduk']!,
            required: true,
          ),
          _buildTextField(
            'Bahan Baku *',
            'Daftar bahan baku yang digunakan',
            controller: _additionalFields['bahanBaku']!,
            required: true,
            maxLines: 3,
          ),
        ]);
        break;
      case PermitType.sni:
        fields.addAll([
          _buildTextField(
            'Nama Produk *',
            'Masukkan nama produk',
            controller: _additionalFields['namaProduk']!,
            required: true,
          ),
          _buildTextField(
            'Standar SNI *',
            'Contoh: SNI 01-2345-2005',
            controller: _additionalFields['standarSNI']!,
            required: true,
          ),
        ]);
        break;
      case PermitType.other:
        fields.addAll([
          _buildTextField(
            'Jenis Sertifikasi *',
            'Masukkan jenis sertifikasi',
            controller: _additionalFields['jenisSertifikasi']!,
            required: true,
          ),
          _buildTextField(
            'Deskripsi',
            'Deskripsi sertifikasi',
            controller: _additionalFields['deskripsi']!,
            maxLines: 3,
          ),
        ]);
        break;
    }
    
    return fields;
  }

  Widget _buildTextField(
    String label,
    String hint, {
    required TextEditingController controller,
    bool required = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Wajib diisi' : null
            : null,
      ),
    );
  }
}

