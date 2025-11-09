import 'package:flutter/material.dart';
import '../models/models.dart';
import 'program_registration.dart';
import 'package:intl/intl.dart';

class ProgramDetailPage extends StatelessWidget {
  final GovernmentProgram program;
  
  const ProgramDetailPage({super.key, required this.program});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMMM yyyy', 'id_ID');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Program'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Program Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFA8E6CF).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFA8E6CF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _getTypeIcon(program.type),
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              program.title,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              program.typeText,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(program.status).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _getStatusColor(program.status)),
                    ),
                    child: Text(
                      _getStatusText(program.status),
                      style: TextStyle(
                        color: _getStatusColor(program.status),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Description
            const Text(
              'Deskripsi Program',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              program.description,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            
            if (program.requirements != null && program.requirements!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Persyaratan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...program.requirements!.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle, size: 20, color: Colors.green),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${entry.key}: ${entry.value}',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
            
            if (program.registrationDate != null) ...[
              const SizedBox(height: 24),
              const Text(
                'Informasi Pendaftaran',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildInfoRow('Tanggal Pendaftaran', dateFormat.format(program.registrationDate!)),
              if (program.applicationNumber != null)
                _buildInfoRow('Nomor Pendaftaran', program.applicationNumber!),
            ],
            
            const SizedBox(height: 32),
            
            // Action Button
            if (program.status == ProgramStatus.available)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProgramRegistrationPage(program: program),
                      ),
                    );
                  },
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
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ProgramStatus status) {
    switch (status) {
      case ProgramStatus.available:
        return Colors.green;
      case ProgramStatus.registered:
        return Colors.blue;
      case ProgramStatus.inProcess:
        return Colors.orange;
      case ProgramStatus.approved:
        return Colors.green;
      case ProgramStatus.rejected:
        return Colors.red;
    }
  }

  String _getStatusText(ProgramStatus status) {
    switch (status) {
      case ProgramStatus.available:
        return 'Tersedia';
      case ProgramStatus.registered:
        return 'Terdaftar';
      case ProgramStatus.inProcess:
        return 'Diproses';
      case ProgramStatus.approved:
        return 'Disetujui';
      case ProgramStatus.rejected:
        return 'Ditolak';
    }
  }

  IconData _getTypeIcon(ProgramType type) {
    switch (type) {
      case ProgramType.kur:
        return Icons.account_balance;
      case ProgramType.umi:
        return Icons.monetization_on;
      case ProgramType.lpdb:
        return Icons.savings;
      case ProgramType.inkubasi:
        return Icons.school;
    }
  }
}

