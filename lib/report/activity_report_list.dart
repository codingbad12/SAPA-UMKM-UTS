import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import 'activity_report_detail.dart';
import 'activity_report_form.dart';
import '../services/services.dart';

class ActivityReportListPage extends StatefulWidget {
  static const routeName = '/activity-report';
  
  const ActivityReportListPage({super.key});
  
  @override
  State<ActivityReportListPage> createState() => _ActivityReportListPageState();
}

class _ActivityReportListPageState extends State<ActivityReportListPage> {
  final int _selectedIndex = 0;
  List<ActivityReport> _reports = [];

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  void _loadReports() {
    setState(() {
      _reports = MockServices.getActivityReports();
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

  Color _getStatusColor(String? status) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pelaporan Kegiatan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ActivityReportFormPage(),
                ),
              ).then((_) => _loadReports());
            },
            tooltip: 'Buat Laporan Baru',
          ),
        ],
      ),
      body: _reports.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.description_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada laporan kegiatan',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ActivityReportFormPage(),
                        ),
                      ).then((_) => _loadReports());
                    },
                    child: const Text('Buat Laporan Baru'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reports.length,
              itemBuilder: (context, index) {
                final report = _reports[index];
                return _buildReportCard(report);
              },
            ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildReportCard(ActivityReport report) {
    final statusColor = _getStatusColor(report.status);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ActivityReportDetailPage(report: report),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      report.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (report.status != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor),
                      ),
                      child: Text(
                        _getStatusText(report.status!),
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                report.description,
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
                    'Tanggal: ${_formatDate(report.reportDate)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  if (report.attachments != null && report.attachments!.isNotEmpty) ...[
                    const SizedBox(width: 16),
                    Icon(Icons.attach_file, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${report.attachments!.length} lampiran',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

