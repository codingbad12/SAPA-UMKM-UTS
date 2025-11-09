import 'package:flutter/material.dart';
import '../marketplace/products_list.dart';
import '../profile/edit_profile_page.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../widgets/bottom_nav.dart';
import '../credit/credit_simulation.dart';
import '../settings/services_menu_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  static const routeName = '/dashboard';

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final int _selectedIndex = 0;

  void _onNavTap(int index) {
    if (index == _selectedIndex) return; // Don't navigate to same page
    
    switch (index) {
      case 0:
        break; // Current page - do nothing
      case 1:
        Navigator.pushReplacementNamed(context, ProductsListPage.routeName);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, TrainingListPage.routeName);
        break;
      case 5:
        Navigator.pushReplacementNamed(context, CreditSimulationPage.routeName);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, ProfileUmkmPage.routeName);
        break;
      case 4:
        Navigator.pushReplacementNamed(context, FaqListPage.routeName);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.store, size: 28, color: const Color.fromARGB(255, 0, 0, 0)),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'SAPA UMKM',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                Text(
                  'Sistem Aplikasi Pendampingan Adaptasi UMKM',
                  style: TextStyle(
                    fontSize: 10,
                    color: const Color.fromARGB(255, 122, 122, 122).withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Tambahkan logika logout
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileCard(),
            const SizedBox(height: 16),
            _buildSummaryBox(),
            const SizedBox(height: 16),
            const Text('Aktivitas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _buildActivityGrid(context),
            const SizedBox(height: 16),
            const Text('Berita',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _buildNewsCarousel(),
            const SizedBox(height: 20),
            _buildHelpSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFA8E6CF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('John Doe',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Text('JohnDoe@email.com'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, EditProfilePage.routeName);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(0, 121, 107, 1),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    minimumSize: const Size(48, 48),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Edit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 32,
              color: Colors.teal,
            ),
          ),
        ],
      ),
    );
  }

  // === RINGKASAN DALAM 1 KOTAK ===
  Widget _buildSummaryBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryItem(Icons.business, 'Profil UMKM', '5'),
          _summaryItem(Icons.shopping_bag, 'Produk Dijual', '10'),
          _summaryItem(Icons.school, 'Modul Training', '4'),
        ],
      ),
    );
  }

  Widget _summaryItem(IconData icon, String title, String count) {
    return Expanded(
      child: InkWell(
        onTap: () {
          // TODO: Navigate to respective sections
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Minimum touch target container
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 24, color: const Color.fromRGBO(0, 121, 107, 1)),
              ),
              const SizedBox(height: 8),
              Text(count,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 18,
                    height: 1.2,
                  )),
              Text(title, 
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === AKTIVITAS ===
  Widget _buildActivityGrid(BuildContext context) {
    final activities = [
      _ActivityItem(
        title: 'Manajemen UMKM',
        subtitle: 'Mengelola Data Usaha, NIB, dan informasi lainnya',
        icon: Icons.badge,
        onTap: () => Navigator.pushReplacementNamed(context, ProfileUmkmPage.routeName),
      ),
      _ActivityItem(
        title: 'Pelatihan & Edukasi',
        subtitle: 'Materi pelatihan, workshop, dan program',
        icon: Icons.school,
        onTap: () => Navigator.pushReplacementNamed(context, TrainingListPage.routeName),
      ),
      _ActivityItem(
        title: 'FAQ & Forum',
        subtitle: 'Konsultasi dan diskusi dengan sesama UMKM',
        icon: Icons.forum,
        onTap: () => Navigator.pushReplacementNamed(context, FaqListPage.routeName),
      ),
      _ActivityItem(
        title: 'Pasar Online',
        subtitle: 'Platform Jual Beli Produk Online',
        icon: Icons.store,
        onTap: () => Navigator.pushReplacementNamed(context, ProductsListPage.routeName),
      ),
      _ActivityItem(
        title: 'Layanan & Pengaturan',
        subtitle: 'Perizinan, simulasi kredit, dan pengaturan',
        icon: Icons.settings,
        onTap: () => Navigator.pushNamed(context, '/services-menu'),
      ),
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final activity = activities[index];
        return _activityListCard(
          title: activity.title,
          subtitle: activity.subtitle,
          icon: activity.icon,
          onTap: activity.onTap,
        );
      },
    );
  }

  Widget _activityListCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      splashColor: Colors.teal.withValues(alpha: 0.1),
      highlightColor: Colors.teal.withValues(alpha: 0.05),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: const Color.fromRGBO(168, 230, 207, 1),
                border: Border.all(color: const Color.fromRGBO(168, 230, 207, 1)),
              ),
              child: Icon(icon, color: const Color.fromRGBO(0, 121, 107, 1), size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black87),
          ],
        ),
      ),
    );
  }

  // === BERITA DENGAN GAMBAR ===
  // News carousel controller + auto-scroll state
  final PageController _newsPageController = PageController(viewportFraction: 0.9);
  bool _newsAutoScrollActive = false;
  int _newsCurrentPage = 0;

  Widget _buildNewsCarousel() {
    final List<String> newsImages = [
      'assets/images/SAPUMKM.jpg',
      'assets/images/TERUMKM.webp',
      'assets/images/SAPAWarga.jpg',
    ];

    // Start auto-scroll once after first build
    if (!_newsAutoScrollActive && mounted) {
      _newsAutoScrollActive = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _startNewsAutoScroll(newsImages.length);
      });
    }

    return SizedBox(
      height: 150,
      child: PageView.builder(
        itemCount: newsImages.length,
        controller: _newsPageController,
        onPageChanged: (p) => _newsCurrentPage = p,
        itemBuilder: (_, i) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(newsImages[i], fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }

  // Helper to auto-advance pages
  void _startNewsAutoScroll(int itemCount) async {
    try {
      while (mounted && _newsAutoScrollActive) {
        await Future.delayed(const Duration(seconds: 3));
        if (!mounted || !_newsAutoScrollActive) break;
        _newsCurrentPage = (_newsCurrentPage + 1) % itemCount;
        _newsPageController.animateToPage(
          _newsCurrentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    } catch (_) {
      // ignore animation errors when widget is disposed
    }
  }

  @override
  void dispose() {
    _newsAutoScrollActive = false;
    _newsPageController.dispose();
    super.dispose();
  }

  // === BANTUAN ===
  Widget _buildHelpSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFA8E6CF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.help_outline),
              SizedBox(width: 8),
              Text('Butuh Bantuan?',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Hubungi support kami atau buka FAQ & Panduan jika Anda membutuhkan bantuan.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, FaqListPage.routeName);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  minimumSize: const Size(48, 48),
                  elevation: 2,
                ),
                child: const Text(
                  'FAQ & Panduan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  minimumSize: const Size(48, 48),
                  elevation: 2,
                ),
                onPressed: () {
                  // TODO: tambahkan kontak support
                },
                child: const Text(
                  'Hubungi Support',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _ActivityItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });
}
