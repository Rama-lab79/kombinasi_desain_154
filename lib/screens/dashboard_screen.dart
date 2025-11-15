import 'package:flutter/material.dart';
import '../models/dashboard_model.dart';
import '../widgets/category_grid.dart';
import '../widgets/info_card.dart';
import '../widgets/activity_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Sample data
  final List<Category> categories = const [
    Category(
      name: 'Produk',
      icon: Icons.shopping_bag,
      color: Colors.blue,
    ),
    Category(
      name: 'Profil',
      icon: Icons.person,
      color: Colors.green,
    ),
    Category(
      name: 'Kontak',
      icon: Icons.contacts,
      color: Colors.orange,
    ),
    Category(
      name: 'Settings',
      icon: Icons.settings,
      color: Colors.purple,
    ),
    Category(
      name: 'Analytics',
      icon: Icons.analytics,
      color: Colors.red,
    ),
    Category(
      name: 'Help',
      icon: Icons.help,
      color: Colors.teal,
    ),
  ];

  final DashboardInfo dashboardInfo = const DashboardInfo(
    title: 'Total Pengguna',
    value: '1,234',
    subtitle: '+12% dari bulan lalu',
    color: Colors.blue,
  );

  final List<Activity> activities = const [
    Activity(
      title: 'Login Berhasil',
      subtitle: 'Anda masuk ke aplikasi',
      icon: Icons.login,
      time: '2 menit lalu',
      color: Colors.green,
    ),
    Activity(
      title: 'Produk Ditambahkan',
      subtitle: 'Smartphone X1 ke keranjang',
      icon: Icons.add_shopping_cart,
      time: '1 jam lalu',
      color: Colors.orange,
    ),
    Activity(
      title: 'Profil Diperbarui',
      subtitle: 'Informasi profil diperbarui',
      icon: Icons.person,
      time: '3 jam lalu',
      color: Colors.blue,
    ),
    Activity(
      title: 'Kontak Baru',
      subtitle: 'Ahmad Rizki ditambahkan',
      icon: Icons.person_add,
      time: '5 jam lalu',
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue[700],
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Tidak ada notifikasi baru'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // ✅ Bagian Atas: GridView Kategori
          Expanded(
            flex: 2, // 40% dari space
            child: CategoryGrid(categories: categories),
          ),
          
          // ✅ Bagian Tengah: Card Informasi
          Expanded(
            flex: 1, // 20% dari space
            child: InfoCard(info: dashboardInfo),
          ),
          
          // ✅ Bagian Bawah: ListTile Aktivitas
          Expanded(
            flex: 2, // 40% dari space
            child: ActivityList(activities: activities),
          ),
        ],
      ),
    );
  }
}