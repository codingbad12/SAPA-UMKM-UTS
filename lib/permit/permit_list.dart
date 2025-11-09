import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import 'permit_detail.dart';
import 'permit_application.dart';

class PermitListPage extends StatefulWidget {
  static const routeName = '/permit';
  
  const PermitListPage({super.key});
  
  @override
  State<PermitListPage> createState() => _PermitListPageState();
}

class _PermitListPageState extends State<PermitListPage> {
  final int _selectedIndex = 0; // Will be added to dashboard navigation
  List<PermitApplication> _permits = [];
  String _filterStatus = 'all';

  @override
  void initState() {
    super.initState();
    _loadPermits();
  }

  void _loadPermits() {
    // Mock data - in real app, this would come from a service
    setState(() {
      _permits = [
        PermitApplication(
          id: '1',
          usahaId: '1',
          type: PermitType.nib,
          status: PermitStatus.approved,
          permitNumber: 'NIB-2024-001234',
          submissionDate: DateTime(2024, 1, 15),
          approvalDate: DateTime(2024, 2, 1),
          notes: 'Izin usaha telah disetujui',
        ),
        PermitApplication(
          id: '2',
          usahaId: '1',
          type: PermitType.brand,
          status: PermitStatus.inReview,
          submissionDate: DateTime(2024, 3, 10),
          notes: 'Sedang dalam proses review',
        ),
        PermitApplication(
          id: '3',
          usahaId: '1',
          type: PermitType.halal,
          status: PermitStatus.submitted,
          submissionDate: DateTime(2024, 4, 5),
        ),
      ];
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

  List<PermitApplication> get _filteredPermits {
    if (_filterStatus == 'all') return _permits;
    return _permits.where((p) {
      switch (_filterStatus) {
        case 'draft':
          return p.status == PermitStatus.draft;
        case 'submitted':
          return p.status == PermitStatus.submitted;
        case 'inReview':
          return p.status == PermitStatus.inReview;
        case 'approved':
          return p.status == PermitStatus.approved;
        case 'rejected':
          return p.status == PermitStatus.rejected;
        default:
          return true;
      }
    }).toList();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layanan Publik & Perizinan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PermitApplicationPage(),
                ),
              );
            },
            tooltip: 'Ajukan Izin Baru',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildFilterChip('all', 'Semua'),
                  const SizedBox(width: 8),
                  _buildFilterChip('draft', 'Draft'),
                  const SizedBox(width: 8),
                  _buildFilterChip('submitted', 'Diajukan'),
                  const SizedBox(width: 8),
                  _buildFilterChip('inReview', 'Review'),
                  const SizedBox(width: 8),
                  _buildFilterChip('approved', 'Disetujui'),
                  const SizedBox(width: 8),
                  _buildFilterChip('rejected', 'Ditolak'),
                ],
              ),
            ),
          ),
          // Permit list
          Expanded(
            child: _filteredPermits.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.description_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada pengajuan izin',
                          style: TextStyle(color: Colors.grey[600], fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PermitApplicationPage(),
                              ),
                            );
                          },
                          child: const Text('Ajukan Izin Baru'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredPermits.length,
                    itemBuilder: (context, index) {
                      final permit = _filteredPermits[index];
                      return _buildPermitCard(permit);
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = _filterStatus == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filterStatus = value;
        });
      },
      selectedColor: const Color(0xFFA8E6CF),
      checkmarkColor: Colors.black,
    );
  }

  Widget _buildPermitCard(PermitApplication permit) {
    final statusColor = _getStatusColor(permit.status);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PermitDetailPage(permit: permit),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          permit.typeText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (permit.permitNumber != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            'No: ${permit.permitNumber}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: statusColor),
                    ),
                    child: Text(
                      permit.statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Diajukan: ${_formatDate(permit.submissionDate)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              if (permit.approvalDate != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.check_circle, size: 16, color: Colors.green[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Disetujui: ${_formatDate(permit.approvalDate!)}',
                      style: TextStyle(fontSize: 12, color: Colors.green[600]),
                    ),
                  ],
                ),
              ],
              if (permit.notes != null && permit.notes!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    permit.notes!,
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

