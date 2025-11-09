import 'package:flutter/material.dart';
import '../models/models.dart';

class ProgramRegistrationPage extends StatefulWidget {
  final GovernmentProgram program;
  
  const ProgramRegistrationPage({super.key, required this.program});
  
  static const routeName = '/program-registration';

  @override
  State<ProgramRegistrationPage> createState() => _ProgramRegistrationPageState();
}

class _ProgramRegistrationPageState extends State<ProgramRegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usahaIdController = TextEditingController();
  final TextEditingController _namaUsahaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final Map<String, TextEditingController> _additionalFields = {};
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    _initializeFields();
  }

  void _initializeFields() {
    switch (widget.program.type) {
      case ProgramType.kur:
        _additionalFields['jumlahPinjaman'] = TextEditingController();
        _additionalFields['jangkaWaktu'] = TextEditingController();
        _additionalFields['tujuanPenggunaan'] = TextEditingController();
        break;
      case ProgramType.umi:
        _additionalFields['jumlahPembiayaan'] = TextEditingController();
        _additionalFields['usaha'] = TextEditingController();
        break;
      case ProgramType.lpdb:
        _additionalFields['jumlahDana'] = TextEditingController();
        _additionalFields['rencanaPenggunaan'] = TextEditingController();
        break;
      case ProgramType.inkubasi:
        _additionalFields['bidangUsaha'] = TextEditingController();
        _additionalFields['tujuan'] = TextEditingController();
        break;
    }
  }

  @override
  void dispose() {
    _usahaIdController.dispose();
    _namaUsahaController.dispose();
    _alamatController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    for (var controller in _additionalFields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submitRegistration() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Anda harus menyetujui syarat dan ketentuan'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // In real app, submit to backend
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pendaftaran program berhasil dikirim'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendaftaran Program'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Program Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFA8E6CF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.program.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.program.typeText,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Form Fields
              const Text(
                'Data Usaha',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildTextField(
                'ID Usaha *',
                'Masukkan ID usaha',
                controller: _usahaIdController,
                required: true,
              ),
              _buildTextField(
                'Nama Usaha *',
                'Masukkan nama usaha',
                controller: _namaUsahaController,
                required: true,
              ),
              _buildTextField(
                'Alamat Usaha *',
                'Masukkan alamat lengkap',
                controller: _alamatController,
                required: true,
                maxLines: 2,
              ),
              _buildTextField(
                'Nomor Telepon *',
                'Masukkan nomor telepon',
                controller: _phoneController,
                required: true,
                keyboardType: TextInputType.phone,
              ),
              _buildTextField(
                'Email *',
                'Masukkan email',
                controller: _emailController,
                required: true,
                keyboardType: TextInputType.emailAddress,
              ),
              
              const SizedBox(height: 24),
              const Text(
                'Informasi Tambahan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ..._buildAdditionalFields(),
              
              const SizedBox(height: 24),
              
              // Terms and Conditions
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _agreeToTerms,
                    onChanged: (value) {
                      setState(() {
                        _agreeToTerms = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _agreeToTerms = !_agreeToTerms;
                        });
                      },
                      child: const Text(
                        'Saya menyetujui syarat dan ketentuan program ini',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitRegistration,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA8E6CF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Daftar Program',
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
    
    switch (widget.program.type) {
      case ProgramType.kur:
        fields.addAll([
          _buildTextField(
            'Jumlah Pinjaman (Rp) *',
            'Masukkan jumlah pinjaman',
            controller: _additionalFields['jumlahPinjaman']!,
            required: true,
            keyboardType: TextInputType.number,
          ),
          _buildTextField(
            'Jangka Waktu (bulan) *',
            'Masukkan jangka waktu',
            controller: _additionalFields['jangkaWaktu']!,
            required: true,
            keyboardType: TextInputType.number,
          ),
          _buildTextField(
            'Tujuan Penggunaan *',
            'Jelaskan tujuan penggunaan dana',
            controller: _additionalFields['tujuanPenggunaan']!,
            required: true,
            maxLines: 3,
          ),
        ]);
        break;
      case ProgramType.umi:
        fields.addAll([
          _buildTextField(
            'Jumlah Pembiayaan (Rp) *',
            'Masukkan jumlah pembiayaan',
            controller: _additionalFields['jumlahPembiayaan']!,
            required: true,
            keyboardType: TextInputType.number,
          ),
          _buildTextField(
            'Jenis Usaha *',
            'Masukkan jenis usaha',
            controller: _additionalFields['usaha']!,
            required: true,
          ),
        ]);
        break;
      case ProgramType.lpdb:
        fields.addAll([
          _buildTextField(
            'Jumlah Dana (Rp) *',
            'Masukkan jumlah dana',
            controller: _additionalFields['jumlahDana']!,
            required: true,
            keyboardType: TextInputType.number,
          ),
          _buildTextField(
            'Rencana Penggunaan *',
            'Jelaskan rencana penggunaan dana',
            controller: _additionalFields['rencanaPenggunaan']!,
            required: true,
            maxLines: 3,
          ),
        ]);
        break;
      case ProgramType.inkubasi:
        fields.addAll([
          _buildTextField(
            'Bidang Usaha *',
            'Masukkan bidang usaha',
            controller: _additionalFields['bidangUsaha']!,
            required: true,
          ),
          _buildTextField(
            'Tujuan Mengikuti Program *',
            'Jelaskan tujuan mengikuti program',
            controller: _additionalFields['tujuan']!,
            required: true,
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

