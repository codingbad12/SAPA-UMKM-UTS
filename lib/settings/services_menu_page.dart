import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';
import '../permit/permit_list.dart';
import '../credit/credit_simulation.dart';
import 'settings_page.dart';

class ServicesMenuPage extends StatefulWidget {
  static const routeName = '/services-menu';
  
  const ServicesMenuPage({super.key});

  @override
  State<ServicesMenuPage> createState() => _ServicesMenuPageState();
}

class _ServicesMenuPageState extends State<ServicesMenuPage> {
  final int _selectedIndex = 5;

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
        // Current page - do nothing
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layanan & Pengaturan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Layanan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildServiceCard(
                    icon: Icons.description,
                    title: 'Layanan Publik & Perizinan',
                    subtitle: 'NIB, Merek, Sertifikasi',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pushNamed(context, PermitListPage.routeName);
                    },
                  ),
                  _buildServiceCard(
                    icon: Icons.calculate,
                    title: 'Simulasi Kredit',
                    subtitle: 'KUR, UMi, LPDB',
                    color: Colors.green,
                    onTap: () {
                      Navigator.pushNamed(context, CreditSimulationPage.routeName);
                    },
                  ),
                  _buildServiceCard(
                    icon: Icons.settings,
                    title: 'Pengaturan',
                    subtitle: 'Notifikasi, Tema, Bahasa',
                    color: Colors.orange,
                    onTap: () {
                      Navigator.pushNamed(context, SettingsPage.routeName);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

