import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:intl/intl.dart';

class ActivityReportDetailPage extends StatelessWidget {
  final ActivityReport report;
  
  const ActivityReportDetailPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMMM yyyy', 'id_ID');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Laporan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            if (report.status != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _getStatusColor(report.status!).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getStatusColor(report.status!),
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getStatusText(report.status!),
                      style: TextStyle(
                        fontSize: 16,
                        color: _getStatusColor(report.status!),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      _getStatusIcon(report.status!),
                      color: _getStatusColor(report.status!),
                      size: 32,
                    ),
                  ],
                ),
              ),
            if (report.status != null) const SizedBox(height: 24),
            
            // Report Information
            const Text(
              'Informasi Laporan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('ID Laporan', report.id),
            _buildInfoRow('ID Usaha', report.usahaId),
            _buildInfoRow('Tanggal Laporan', dateFormat.format(report.reportDate)),
            
            const SizedBox(height: 24),
            const Text(
              'Judul',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              report.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            
            const SizedBox(height: 24),
            const Text(
              'Deskripsi Kegiatan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                report.description,
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            ),
            
            if (report.attachments != null && report.attachments!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Lampiran',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...report.attachments!.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.attach_file),
                    title: Text('Lampiran ${entry.key + 1}'),
                    trailing: const Icon(Icons.download),
                    onTap: () {
                      // TODO: Download attachment
                    },
                  ),
                );
              }),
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'submitted':
        return Colors.blue;
      case 'reviewed':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'submitted':
        return 'Telah Diajukan';
      case 'reviewed':
        return 'Telah Direview';
      case 'rejected':
        return 'Ditolak';
      default:
        return 'Draft';
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'submitted':
        return Icons.send;
      case 'reviewed':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.edit;
    }
  }
}


