import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import 'community_training_detail.dart';
import '../services/services.dart';
import 'package:intl/intl.dart';

class CommunityTrainingListPage extends StatefulWidget {
  static const routeName = '/community-training';
  
  const CommunityTrainingListPage({super.key});
  
  @override
  State<CommunityTrainingListPage> createState() => _CommunityTrainingListPageState();
}

class _CommunityTrainingListPageState extends State<CommunityTrainingListPage> {
  final int _selectedIndex = 0;
  List<CommunityTraining> _trainings = [];

  @override
  void initState() {
    super.initState();
    _loadTrainings();
  }

  void _loadTrainings() {
    setState(() {
      _trainings = MockServices.getCommunityTrainings();
    });
  }

  void _onNavTap(int index) {
    if (index == _selectedIndex) return;
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, DashboardPage.routeName);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, ProductsListPage.routeName);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, TrainingListPage.routeName);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, ProfileUmkmPage.routeName);
        break;
      case 4:
        Navigator.pushReplacementNamed(context, FaqListPage.routeName);
        break;
      case 5:
        Navigator.pushReplacementNamed(context, CreditSimulationPage.routeName);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pelatihan Komunitas'),
      ),
      body: _trainings.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada pelatihan komunitas',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _trainings.length,
              itemBuilder: (context, index) {
                final training = _trainings[index];
                return _buildTrainingCard(training);
              },
            ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildTrainingCard(CommunityTraining training) {
    final dateFormat = DateFormat('d MMM yyyy', 'id_ID');
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CommunityTrainingDetailPage(training: training),
            ),
          ).then((_) => _loadTrainings());
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFA8E6CF).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.school,
                      color: Color(0xFF00796B),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          training.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          training.organizer,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (training.isRegistered)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.green),
                      ),
                      child: const Text(
                        'Terdaftar',
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                training.description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${dateFormat.format(training.startDate)} - ${dateFormat.format(training.endDate)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      training.location,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


