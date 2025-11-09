import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import '../services/services.dart';
import 'usaha_detail.dart';
import 'add_profile_umkm.dart';
import 'edit_profile_umkm.dart';
import '../report/activity_report_list.dart';
import '../report/activity_report_form.dart';
import 'package:intl/intl.dart';

class ProfileUmkmPage extends StatefulWidget {
  static const routeName = '/profile';
  
  const ProfileUmkmPage({super.key});

  @override
  State<ProfileUmkmPage> createState() => _ProfileUmkmPageState();
}

class _ProfileUmkmPageState extends State<ProfileUmkmPage> {
  final int _selectedIndex = 3; // Profile page is index 3
  final TextEditingController _searchController = TextEditingController();
  List<Usaha> _filteredUsahaList = [];
  List<Usaha> _usahaList = [];
  late DateFormat dateFormat;

  @override
  void initState() {
    super.initState();
    _usahaList = MockServices.getUsahaList();
    _filteredUsahaList = _usahaList;
    _searchController.addListener(_filterUsaha);
    // Locale data is initialized in main.dart, so we can use DateFormat directly
    dateFormat = DateFormat('d MMM yyyy', 'id_ID');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterUsaha() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredUsahaList = _usahaList;
      } else {
        _filteredUsahaList = _usahaList.where((usaha) {
          return usaha.name.toLowerCase().contains(query) ||
              usaha.category.toLowerCase().contains(query) ||
              usaha.city.toLowerCase().contains(query) ||
              usaha.province.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _onNavTap(int index) {
    if (index == _selectedIndex) return; // Don't navigate to same page
    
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
        // Current page - do nothing
        break;
      case 4:
        Navigator.pushReplacementNamed(context, FaqListPage.routeName);
        break;
      case 5:
        Navigator.pushNamed(context, '/services-menu');
        break;
    }
  }

  int _getTotalUsaha() => _usahaList.length;
  int _getAktifUsaha() => _usahaList.where((u) => u.status == UsahaStatus.aktif).length;
  int _getPendingUsaha() => _usahaList.where((u) => u.status == UsahaStatus.pending).length;
  int _getNonAktifUsaha() => _usahaList.where((u) => u.status == UsahaStatus.nonAktif).length;

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Kuliner':
        return Icons.restaurant;
      case 'Fashion':
        return Icons.checkroom;
      case 'Kerajinan':
        return Icons.brush;
      case 'Jasa':
        return Icons.build;
      default:
        return Icons.business;
    }
  }

  Color _getStatusColor(UsahaStatus status) {
    switch (status) {
      case UsahaStatus.aktif:
        return Colors.green;
      case UsahaStatus.pending:
        return Colors.orange;
      case UsahaStatus.nonAktif:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manajemen UMKM',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'add') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddProfileUmkmPage(),
                  ),
                );
              } else if (value == 'report') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ActivityReportListPage(),
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'add',
                child: Row(
                  children: [
                    Icon(Icons.add),
                    SizedBox(width: 8),
                    Text('Tambah Profil UMKM'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'report',
                child: Row(
                  children: [
                    Icon(Icons.assessment),
                    SizedBox(width: 8),
                    Text('Pelaporan Kegiatan'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari berdasarkan nama, jenis usaha, atau lokasi...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // Summary Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('Total UMKM', _getTotalUsaha().toString(), const Color(0xFFA8E6CF)),
                _buildSummaryItem('Aktif', _getAktifUsaha().toString(), Colors.green),
                _buildSummaryItem('Pending', _getPendingUsaha().toString(), Colors.orange),
                _buildSummaryItem('Non-Aktif', _getNonAktifUsaha().toString(), Colors.red),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List of Usaha
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredUsahaList.length,
              itemBuilder: (context, index) {
                final usaha = _filteredUsahaList[index];
                return _buildUsahaCard(context, usaha, dateFormat);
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

  Widget _buildSummaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildUsahaCard(BuildContext context, Usaha usaha, DateFormat dateFormat) {
    final statusColor = _getStatusColor(usaha.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UsahaDetailPage(usaha: usaha),
            ),
          );
        },
        child: Column(
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFA8E6CF),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          usaha.name,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              _getCategoryIcon(usaha.category),
                              size: 16,
                              color: const Color.fromARGB(179, 0, 0, 0),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              usaha.category,
                              style: const TextStyle(
                                color: Color.fromARGB(179, 0, 0, 0),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          usaha.statusText,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Details Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          usaha.imageUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 80,
                              height: 80,
                              color: Colors.grey[300],
                              child: const Icon(Icons.store, size: 40),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'NIB ',
                                  style: TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                                Expanded(
                                  child: Text(
                                    usaha.nib,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.teal, size: 20),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditProfileUmkmPage(usaha: usaha),
                                      ),
                                    );
                                  },
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 16, color: Colors.green),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    '${usaha.city}, ${usaha.province}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.phone, size: 16, color: Colors.blue),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    usaha.phone,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.email, size: 16, color: Colors.purple),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    usaha.email,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                                  onPressed: () {
                                    // TODO: Delete usaha
                                  },
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      usaha.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Terdaftar: ${dateFormat.format(usaha.registrationDate)}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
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
}
