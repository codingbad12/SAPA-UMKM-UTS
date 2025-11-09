import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/services.dart';
import 'package:intl/intl.dart';

class CommunityTrainingDetailPage extends StatefulWidget {
  final CommunityTraining training;
  
  const CommunityTrainingDetailPage({super.key, required this.training});

  @override
  State<CommunityTrainingDetailPage> createState() => _CommunityTrainingDetailPageState();
}

class _CommunityTrainingDetailPageState extends State<CommunityTrainingDetailPage> {
  bool _isRegistered = false;

  @override
  void initState() {
    super.initState();
    _isRegistered = widget.training.isRegistered;
  }

  void _toggleRegistration() {
    setState(() {
      _isRegistered = !_isRegistered;
      // In real app, update backend
      if (_isRegistered) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Berhasil mendaftar pelatihan'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pendaftaran dibatalkan'),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMMM yyyy', 'id_ID');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pelatihan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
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
                        child: const Icon(
                          Icons.school,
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
                              widget.training.title,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.training.organizer,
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
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Description
            const Text(
              'Deskripsi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.training.description,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            
            const SizedBox(height: 24),
            
            // Information
            const Text(
              'Informasi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Tanggal Mulai', dateFormat.format(widget.training.startDate)),
            _buildInfoRow('Tanggal Selesai', dateFormat.format(widget.training.endDate)),
            _buildInfoRow('Lokasi', widget.training.location),
            _buildInfoRow('Penyelenggara', widget.training.organizer),
            
            const SizedBox(height: 32),
            
            // Registration Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _toggleRegistration,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isRegistered ? Colors.grey : const Color(0xFFA8E6CF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _isRegistered ? 'Batalkan Pendaftaran' : 'Daftar Pelatihan',
                  style: const TextStyle(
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
}


