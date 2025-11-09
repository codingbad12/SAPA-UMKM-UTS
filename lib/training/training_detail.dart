import 'package:flutter/material.dart';
import '../models/models.dart';

class TrainingDetailPage extends StatefulWidget {
  static const routeName = '/training-detail';
  final Training training;
  
  const TrainingDetailPage({super.key, required this.training});
  
  @override
  State<TrainingDetailPage> createState() => _TrainingDetailPageState();
}

class _TrainingDetailPageState extends State<TrainingDetailPage> {
  bool _isRegistered = false;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    // In real app, check registration status from backend
  }

  void _registerTraining() {
    setState(() {
      _isRegistered = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Berhasil mendaftar pelatihan'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _startTraining() {
    if (!_isRegistered) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan daftar terlebih dahulu'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    // Navigate to E-Learning module
    Navigator.pushNamed(context, '/e-learning', arguments: widget.training);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pelatihan'),
        backgroundColor: const Color(0xFFA8E6CF),
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header image
            Container(
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.training.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            // Content section
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and metadata
                  Text(
                    widget.training.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        widget.training.duration,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      SizedBox(width: 16),
                      Icon(Icons.star, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        widget.training.level,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  
                  // Description
                  Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.training.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 24),
                  
                  // What you'll learn section
                  Text(
                    'Apa yang akan Anda Pelajari',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  SizedBox(height: 12),
                  _buildLearningPoint('Memahami konsep dasar dan strategi implementasi'),
                  _buildLearningPoint('Menerapkan teknik-teknik praktis dalam bisnis'),
                  _buildLearningPoint('Mengoptimalkan performa dan hasil usaha'),
                  _buildLearningPoint('Mengatasi tantangan yang sering muncul'),
                  SizedBox(height: 24),
                  
                  // Course content section
                  Text(
                    'Konten Pelatihan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFA8E6CF),
                    ),
                  ),
                  SizedBox(height: 12),
                  _buildModuleSection('Pendahuluan', 'Konsep dasar dan pengenalan topik'),
                  _buildModuleSection('Pembahasan Inti', 'Teknik dan strategi implementasi'),
                  _buildModuleSection('Studi Kasus', 'Contoh penerapan dalam dunia nyata'),
                  _buildModuleSection('Praktik Langsung', 'Latihan mandiri dengan panduan'),
                  _buildModuleSection('Kesimpulan', 'Rangkuman dan langkah selanjutnya'),
                  SizedBox(height: 24),
                  
                  // Registration Status
                  if (_isRegistered) ...[
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Text(
                                'Terdaftar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          if (_progress > 0) ...[
                            SizedBox(height: 8),
                            Text('Progress: ${_progress.toStringAsFixed(0)}%'),
                            SizedBox(height: 4),
                            LinearProgressIndicator(value: _progress / 100),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                  ],
                  
                  // Action buttons
                  if (!_isRegistered)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _registerTraining,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFA8E6CF),
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: Size(48, 48),
                        ),
                        child: Text(
                          'Daftar Pelatihan',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _startTraining,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA8E6CF),
                              foregroundColor: Colors.black,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              minimumSize: Size(48, 48),
                            ),
                            child: Text(
                              'Mulai Pelatihan',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/e-learning', arguments: widget.training);
                            },
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              minimumSize: Size(48, 48),
                              side: const BorderSide(color: Color(0xFFA8E6CF)),
                            ),
                            child: Text(
                              'Modul E-Learning',
                              style: TextStyle(
                                fontSize: 16,
                                color: const Color(0xFFA8E6CF),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildLearningPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green[600], size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildModuleSection(String title, String description) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFA8E6CF).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.play_circle_fill, color: Color(0xFFA8E6CF)),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: Icon(Icons.lock_open, color: Colors.green[600]),
      ),
    );
  }
}
