import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../dashboard/dashboard.dart';
import '../marketplace/products_list.dart';
import '../training/training_list.dart';
import '../umkm/profile_umkm.dart';
import '../faq/faq_list.dart';

class CreditSimulationPage extends StatefulWidget {
  const CreditSimulationPage({super.key});
  static const routeName = '/credit-simulation';

  @override
  State<CreditSimulationPage> createState() => _CreditSimulationPageState();
}

class _CreditSimulationPageState extends State<CreditSimulationPage> {
  final _amountController = TextEditingController(text: '100000000');
  final _monthsController = TextEditingController(text: '12');
  final _rateController = TextEditingController(text: '10');
  String _type = 'Flat';
  final int _selectedIndex = 5; // Simulasi Kredit tab index

  @override
  void dispose() {
    _amountController.dispose();
    _monthsController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulasi Kredit'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, DashboardPage.routeName),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Simulasi Kredit',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildField(
                      label: 'Jumlah Kredit (rupiah)',
                      controller: _amountController,
                      suffix: const Icon(Icons.edit_note, size: 18),
                    ),
                    const SizedBox(height: 10),
                    _buildField(
                      label: 'Jangka Waktu (bulan)',
                      controller: _monthsController,
                      suffix: const Icon(Icons.calendar_today, size: 16),
                    ),
                    const SizedBox(height: 10),
                    _buildField(
                      label: 'Bunga Pertahun (%)',
                      controller: _rateController,
                      suffix: const Icon(Icons.percent, size: 18),
                    ),
                    const SizedBox(height: 10),
                    const Text('Jenis Kredit', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: _type,
                      items: const [
                        DropdownMenuItem(value: 'Flat', child: Text('Flat')),
                        DropdownMenuItem(value: 'Efektif', child: Text('Efektif')),
                        DropdownMenuItem(value: 'Anuitas', child: Text('Anuitas')),
                      ],
                      onChanged: (v) => setState(() => _type = v ?? 'Flat'),
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            // Non-functional placeholder per requirement
                          },
                          child: const Text('Hitung'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () {
                            _amountController.text = '';
                            _monthsController.text = '';
                            _rateController.text = '';
                            setState(() => _type = 'Flat');
                          },
                          child: const Text('Ulangi'),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Placeholder result section based on the provided design
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Pinjaman Anda',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _infoRow('Total Pinjaman', 'Rp. 100,000,000,-'),
                    _infoRow('Lama Pinjaman', '12'),
                    _infoRow('Bunga Pertahun', '10 %'),
                    _infoRow('Angsuran Pokok Perbulan', 'Rp. 8,333,333,-'),
                    _infoRow('Angsuran Bunga Perbulan', 'Rp. 833,333,-'),
                    _infoRow('Total angsuran per bulan', 'Rp. 9,166,667,-'),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text('Jadwal Angsuran (contoh)',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    _buildScheduleTable(),
                  ],
                ),
              ),
            ),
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

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.grey.shade100,
            suffixIcon: suffix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }

  // Removed Radio in favor of Dropdown to avoid deprecation warnings

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildScheduleTable() {
    final rows = List.generate(12, (i) => i + 1);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Bulan')),
          DataColumn(label: Text('Pokok')),
          DataColumn(label: Text('Bunga')),
          DataColumn(label: Text('Angsuran')),
          DataColumn(label: Text('Sisa Pinjaman')),
        ],
        rows: rows
            .map((m) => DataRow(cells: [
                  DataCell(Text('$m')),
                  const DataCell(Text('Rp. 8,333,333,-')),
                  const DataCell(Text('Rp. 833,333,-')),
                  const DataCell(Text('Rp. 9,166,667,-')),
                  DataCell(Text('Rp. ${100000000 - 8333333 * m},-')),
                ]))
            .toList(),
      ),
    );
  }
}
