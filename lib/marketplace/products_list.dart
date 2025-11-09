import 'package:flutter/material.dart';
import 'add_product.dart';
import 'edit_product.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../umkm/profile_umkm.dart';
import '../training/training_list.dart';
import '../faq/faq_list.dart';
import '../credit/credit_simulation.dart';
import 'product_detail.dart';

class ProductsListPage extends StatefulWidget {
  const ProductsListPage({super.key});
  static const routeName = '/products';

  @override
  State<ProductsListPage> createState() => _ProductsListPageState();
}

class _ProductsListPageState extends State<ProductsListPage> {
  final int _selectedIndex = 1; // Marketplace page is index 1

  void _onNavTap(int index) {
    if (index == _selectedIndex) return; // Don't navigate to same page
    
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, DashboardPage.routeName);
        break;
      case 1:
        // Current page - do nothing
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

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Nasi Goreng Komplit',
      'umkm': 'Kantin Bu Dewi',
      'price': 20000,
      'stock': '50 porsi',
      'category': 'Makanan',
      'available': true,
      'date': '2 Feb 2025',
      'image': 'assets/images/NasiGO.jpg',
      'desc': 'Nasi Goreng Komplit dengan Sosis dan Ayam.'
    },
    {
      'name': 'Nasi Katsu',
      'umkm': 'Jepang Rasa Lokal',
      'price': 30000,
      'stock': '30 porsi',
      'category': 'Makanan',
      'available': true,
      'date': '4 Nov 2025',
      'image': 'assets/images/Katsu.jpg',
      'desc': 'Nasi Katsu dengan saus spesial buatan sendiri.'
    },
    {
      'name': 'Blazer Pria Casual',
      'umkm': 'Jas Hitam',
      'price': 350000,
      'stock': '15 pcs',
      'category': 'Fashion',
      'available': true,
      'date': '10 Mar 2025',
      'image': 'assets/images/Jas.jpg',
      'desc': 'Jas Hitam dengan desain modern dan bahan berkualitas.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace Digital'),
        centerTitle: false,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AddProductPage()));
            },
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              'Tambah',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromRGBO(0, 150, 136, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 12),
            _buildSummaryRow(),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final p = _products[index];
                  return _buildProductCard(p);
                },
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

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Cari produk, UMKM, kategori...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSummaryRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _SummaryItem(label: 'Produk', value: '3'),
        _SummaryItem(label: 'Kategori', value: '3'),
        _SummaryItem(label: 'Tersedia', value: '3'),
      ],
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailPage(product: {
                // Map list fields onto detail expectations
                'name': product['name'],
                'price': product['price'],
                'stock': product['stock'],
                'category': product['category'],
                'available': product['available'] ?? true,
                'dateAdded': product['date'] ?? '-',
                'lastUpdated': product['date'] ?? '-',
                'status': (product['available'] ?? true) ? 'Aktif' : 'Nonaktif',
                'umkm': product['umkm'],
                'location': 'Bandung, Jawa Barat',
                'phone': '+6281234567890',
                'desc': product['desc'],
                'image': product['image'],
              }),
            ),
          );
        },
        child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                product['image'],
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(product['name'],
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding:
                            const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        child: const Text(
                          'Tersedia',
                          style: TextStyle(
                              fontSize: 12, color: Colors.green, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  Text(product['umkm'],
                      style: const TextStyle(color: Colors.blue)),
                  Text('Rp ${product['price']}', style: const TextStyle(
                      fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.fastfood, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(product['category']),
                      const SizedBox(width: 12),
                      const Icon(Icons.inventory_2, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(product['stock']),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['desc'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  Text('Ditambahkan: ${product['date']}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              children: [
                IconButton(
                    icon: const Icon(Icons.edit, color: Colors.teal),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProductPage(product: product),
                        ),
                      );
                    }),
                IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // TODO: hapus produk
                    }),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
