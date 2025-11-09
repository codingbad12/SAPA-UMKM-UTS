import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import 'program_detail.dart';
import 'program_registration.dart';
import '../services/services.dart';

class ProgramListPage extends StatefulWidget {
  static const routeName = '/program';
  
  const ProgramListPage({super.key});
  
  @override
  State<ProgramListPage> createState() => _ProgramListPageState();
}

class _ProgramListPageState extends State<ProgramListPage> {
  final int _selectedIndex = 0;
  List<GovernmentProgram> _programs = [];
  ProgramType? _filterType;

  @override
  void initState() {
    super.initState();
    _loadPrograms();
  }

  void _loadPrograms() {
    setState(() {
      _programs = MockServices.getGovernmentPrograms();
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

  List<GovernmentProgram> get _filteredPrograms {
    if (_filterType == null) return _programs;
    return _programs.where((p) => p.type == _filterType).toList();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Program Pemberdayaan Pemerintah'),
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
                  _buildFilterChip(null, 'Semua'),
                  const SizedBox(width: 8),
                  _buildFilterChip(ProgramType.kur, 'KUR'),
                  const SizedBox(width: 8),
                  _buildFilterChip(ProgramType.umi, 'UMi'),
                  const SizedBox(width: 8),
                  _buildFilterChip(ProgramType.lpdb, 'LPDB'),
                  const SizedBox(width: 8),
                  _buildFilterChip(ProgramType.inkubasi, 'Inkubasi'),
                ],
              ),
            ),
          ),
          // Program list
          Expanded(
            child: _filteredPrograms.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Tidak ada program tersedia',
                          style: TextStyle(color: Colors.grey[600], fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredPrograms.length,
                    itemBuilder: (context, index) {
                      final program = _filteredPrograms[index];
                      return _buildProgramCard(program);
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

  Widget _buildFilterChip(ProgramType? type, String label) {
    final isSelected = _filterType == type;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filterType = type;
        });
      },
      selectedColor: const Color(0xFFA8E6CF),
      checkmarkColor: Colors.black,
    );
  }

  Widget _buildProgramCard(GovernmentProgram program) {
    final statusColor = _getStatusColor(program.status);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProgramDetailPage(program: program),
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
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFA8E6CF).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getTypeIcon(program.type),
                      color: const Color(0xFF00796B),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          program.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          program.typeText,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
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
                      _getStatusText(program.status),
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
              Text(
                program.description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (program.registrationDate != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Terdaftar: ${_formatDate(program.registrationDate!)}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

