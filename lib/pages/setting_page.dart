import 'package:flutter/material.dart';
import 'package:uts_ajengnayya_241011700526/pages/profile.dart';
import 'package:uts_ajengnayya_241011700526/pages/dashboard.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  bool isDarkMode = false;
  bool isNotification = true;
  bool isLocation = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,

        title: const Text(
          "Settings",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// PROFILE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF6A11CB),
                    Color(0xFF2575FC),
                  ],
                ),

                borderRadius: BorderRadius.circular(25),

                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,

                    child: ClipOval(
                      child: Image.network(
                        ProfilePageState.imageUrl,

                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,

                        errorBuilder:
                            (context, error, stackTrace) {

                          return const Icon(
                            Icons.person,
                            size: 45,
                            color: Colors.grey,
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    ProfilePageState.nama,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    ProfilePageState.jurusan,

                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Text(
                      "Active Student",

                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// GENERAL SETTINGS
            buildSectionTitle("General Settings"),

            buildSettingCard(
              child: Column(
                children: [

                  /// DARK MODE
                  SwitchListTile(
                    value: isDarkMode,

                    onChanged: (value) {
                      setState(() {
                        isDarkMode = value;
                      });
                    },

                    secondary: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color:
                            Colors.deepPurple.withOpacity(0.1),

                        borderRadius:
                            BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.dark_mode,
                        color: Colors.deepPurple,
                      ),
                    ),

                    title: const Text(
                      "Dark Mode",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: const Text(
                      "Aktifkan tema gelap",
                    ),
                  ),

                  const Divider(),

                  /// NOTIFICATION
                  SwitchListTile(
                    value: isNotification,

                    onChanged: (value) {
                      setState(() {
                        isNotification = value;
                      });
                    },

                    secondary: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),

                        borderRadius:
                            BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.notifications_active,
                        color: Colors.red,
                      ),
                    ),

                    title: const Text(
                      "Notifications",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: const Text(
                      "Aktifkan notifikasi aplikasi",
                    ),
                  ),

                  const Divider(),

                  /// LOCATION
                  SwitchListTile(
                    value: isLocation,

                    onChanged: (value) {
                      setState(() {
                        isLocation = value;
                      });
                    },

                    secondary: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),

                        borderRadius:
                            BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.location_on,
                        color: Colors.green,
                      ),
                    ),

                    title: const Text(
                      "Location Access",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: const Text(
                      "Izinkan akses lokasi",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// MORE OPTIONS
            buildSectionTitle("More Options"),

            buildMenuTile(
              icon: Icons.person,
              color: Colors.blue,
              title: "Account",
              subtitle: "Edit informasi akun",
            ),

            buildMenuTile(
              icon: Icons.lock,
              color: Colors.orange,
              title: "Privacy",
              subtitle: "Keamanan dan privasi akun",
            ),

            buildMenuTile(
              icon: Icons.help,
              color: Colors.purple,
              title: "Help Center",
              subtitle: "Bantuan dan dukungan",
            ),

            const SizedBox(height: 30),

            /// BUTTON BACK
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const DashboardPage(),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF2575FC),

                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Back to Dashboard",

                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// BUTTON LOGOUT
            SizedBox(
              width: double.infinity,

              child: OutlinedButton.icon(
                onPressed: () {

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content:
                          Text("Logout berhasil"),
                    ),
                  );
                },

                icon: const Icon(
                  Icons.logout,
                  color: Colors.red,
                ),

                label: const Text(
                  "Logout",

                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),

                  side: const BorderSide(
                    color: Colors.red,
                    width: 1.5,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// TITLE
  Widget buildSectionTitle(String title) {

    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),

        child: Text(
          title,

          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// CARD
  Widget buildSettingCard({
    required Widget child,
  }) {

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),

      child: child,
    );
  }

  /// MENU TILE
  Widget buildMenuTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {

    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 5,
          ),
        ],
      ),

      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(
            icon,
            color: color,
          ),
        ),

        title: Text(
          title,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
      ),
    );
  }
}