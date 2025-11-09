import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:intl/intl.dart';

class PermitDetailPage extends StatelessWidget {
  final PermitApplication permit;
  
  const PermitDetailPage({super.key, required this.permit});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMMM yyyy', 'id_ID');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengajuan Izin'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _getStatusColor(permit.status).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getStatusColor(permit.status),
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        permit.typeText,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        permit.statusText,
                        style: TextStyle(
                          fontSize: 14,
                          color: _getStatusColor(permit.status),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    _getStatusIcon(permit.status),
                    size: 48,
                    color: _getStatusColor(permit.status),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Permit Information
            const Text(
              'Informasi Pengajuan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('ID Pengajuan', permit.id),
            if (permit.permitNumber != null)
              _buildInfoRow('Nomor Izin', permit.permitNumber!),
            _buildInfoRow('ID Usaha', permit.usahaId),
            _buildInfoRow('Tanggal Pengajuan', dateFormat.format(permit.submissionDate)),
            if (permit.approvalDate != null)
              _buildInfoRow('Tanggal Persetujuan', dateFormat.format(permit.approvalDate!)),
            
            if (permit.notes != null && permit.notes!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Catatan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  permit.notes!,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ],
            
            const SizedBox(height: 32),
            
            // Actions
            if (permit.status == PermitStatus.draft) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Edit permit
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA8E6CF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Edit Pengajuan'),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (permit.status == PermitStatus.approved) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // TODO: Download permit
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('Download Izin'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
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
            width: 120,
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

  Color _getStatusColor(PermitStatus status) {
    switch (status) {
      case PermitStatus.draft:
        return Colors.grey;
      case PermitStatus.submitted:
        return Colors.blue;
      case PermitStatus.inReview:
        return Colors.orange;
      case PermitStatus.approved:
        return Colors.green;
      case PermitStatus.rejected:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(PermitStatus status) {
    switch (status) {
      case PermitStatus.draft:
        return Icons.edit;
      case PermitStatus.submitted:
        return Icons.send;
      case PermitStatus.inReview:
        return Icons.hourglass_empty;
      case PermitStatus.approved:
        return Icons.check_circle;
      case PermitStatus.rejected:
        return Icons.cancel;
    }
  }
}

