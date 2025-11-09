import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          "Selamat datang di SAPA UMKM!",
          style: TextStyle(fontSize: 20, color: Colors.green),
        ),
      ),
    );
  }
}
