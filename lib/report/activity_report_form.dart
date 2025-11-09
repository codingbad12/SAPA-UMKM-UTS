import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ActivityReportFormPage extends StatefulWidget {
  final String? usahaId;
  
  const ActivityReportFormPage({super.key, this.usahaId});
  
  static const routeName = '/activity-report-form';

  @override
  State<ActivityReportFormPage> createState() => _ActivityReportFormPageState();
}

class _ActivityReportFormPageState extends State<ActivityReportFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _usahaIdController = TextEditingController();
  List<File> _attachments = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (widget.usahaId != null) {
      _usahaIdController.text = widget.usahaId!;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _usahaIdController.dispose();
    super.dispose();
  }

  Future<void> _pickAttachment() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _attachments.add(File(image.path));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error mengambil file: $e')),
      );
    }
  }

  void _removeAttachment(int index) {
    setState(() {
      _attachments.removeAt(index);
    });
  }

  void _submitReport() {
    if (_formKey.currentState!.validate()) {
      // In real app, submit to backend
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Laporan kegiatan berhasil dikirim'),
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
        title: const Text('Buat Laporan Kegiatan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Laporan Kegiatan dan Perkembangan Usaha',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Laporkan kegiatan dan perkembangan usaha Anda ke pemerintah',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              
              _buildTextField(
                'ID Usaha *',
                'Masukkan ID usaha',
                controller: _usahaIdController,
                required: true,
              ),
              _buildTextField(
                'Judul Laporan *',
                'Contoh: Laporan Bulanan Januari 2024',
                controller: _titleController,
                required: true,
              ),
              _buildTextField(
                'Deskripsi Kegiatan *',
                'Jelaskan kegiatan dan perkembangan usaha secara detail',
                controller: _descriptionController,
                required: true,
                maxLines: 8,
              ),
              
              const SizedBox(height: 24),
              const Text(
                'Lampiran (Opsional)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._attachments.asMap().entries.map((entry) {
                    return Chip(
                      label: Text('Lampiran ${entry.key + 1}'),
                      onDeleted: () => _removeAttachment(entry.key),
                      deleteIcon: const Icon(Icons.close, size: 18),
                    );
                  }).toList(),
                  ActionChip(
                    avatar: const Icon(Icons.add),
                    label: const Text('Tambah Lampiran'),
                    onPressed: _pickAttachment,
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA8E6CF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Kirim Laporan',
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


