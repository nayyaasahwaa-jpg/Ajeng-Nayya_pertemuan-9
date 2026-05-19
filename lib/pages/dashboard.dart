import 'package:flutter/material.dart';
import 'profile.dart';
import 'package:uts_ajengnayya_241011700526/pages/setting_page.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p1.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p2.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p3.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p4.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p5.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p6.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p7.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p8.dart';
import 'package:uts_ajengnayya_241011700526/pertemuan.dart/p9.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> menuItems = [
    {
      "title": "Pertemuan 1",
      "icon": Icons.menu_book,
      "color": Colors.blue,
      "page": const P1Page(),
    },
    {
      "title": "Pertemuan 2",
      "icon": Icons.menu_book,
      "color": Colors.green,
      "page": const P2Page(),
    },
    {
      "title": "Pertemuan 3",
      "icon": Icons.menu_book,
      "color": Colors.orange,
      "page": const P3Page(),
    },
    {
      "title": "Pertemuan 4",
      "icon": Icons.menu_book,
      "color": Colors.purple,
      "page": const P4Page(),
    },
    {
      "title": "Pertemuan 5",
      "icon": Icons.menu_book,
      "color": Colors.teal,
      "page": ListViewPage(),
    },
    {
      "title": "Pertemuan 6",
      "icon": Icons.menu_book,
      "color": Colors.red,
      "page": const CheckboxPage(),
    },
    {
      "title": "Pertemuan 7",
      "icon": Icons.menu_book,
      "color": Colors.indigo,
      "page": const RadiobuttonPage(),
    },
    {
      "title": "Pertemuan 8",
      "icon": Icons.menu_book,
      "color": const Color.fromARGB(255, 181, 63, 93),
      "page": const AutocompleteSpinPage(),
    },
    {
      "title": "Pertemuan 9",
      "icon": Icons.menu_book,
      "color": const Color.fromARGB(255, 255, 132, 75),
      "page": const Pertemuan9Page(),
    },
  ];

  final List<Widget> pages = [
    const SizedBox(),
    const ProfilePage(),
    const SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget buildDashboard() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        itemCount: menuItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final item = menuItems[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => item['page'],
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    item['color'].withOpacity(0.8),
                    item['color'],
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: item['color'].withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white,
                    child: Icon(
                      item['icon'],
                      color: item['color'],
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    item['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? "Dashboard"
              : _selectedIndex == 1
                  ? "Profile"
                  : "Settings",
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.indigo,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
        ),
      ),

      body: _selectedIndex == 0
          ? buildDashboard()
          : pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}