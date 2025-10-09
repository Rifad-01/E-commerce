import 'package:e_commerce/controllers/user_provider.dart';
import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser != null) {
        await userProvider.fetchUser(currentUser.uid);
      } else {
        print("No user is currently logged in.");
      }
    });
  }

  bool darkMode = true;
  bool notifications = false;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    if (userProvider.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (userProvider.errorMessage != null) {
      return Scaffold(body: Center(child: Text(userProvider.errorMessage!)));
    }

    if (userProvider.user == null) {
      return const Scaffold(
        body: Center(child: Text("User data not available")),
      );
    }
    final user = userProvider.user!;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,

        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.yellow,
              child: Icon(Icons.person, size: 60, color: Colors.red),
            ),
            const SizedBox(height: 14),
            Text(
              user.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(user.email, style: TextStyle(color: Colors.green)),
            const SizedBox(height: 18),

            // GENERAL SECTION
            sectionTitle('GENERAL'),
            profileCard([
              profileItem(Icons.home, 'Addresses', 'Home'),
              profileItem(Icons.payment, 'Payments', user.phone),
              profileItem(Icons.receipt_long, 'Order History', ''),
            ]),

            const SizedBox(height: 24),

            // SETTINGS SECTION
            sectionTitle('SETTINGS'),
            profileCard([
              toggleItem(Icons.dark_mode, 'Dark Mode', darkMode, (v) {
                setState(() => darkMode = v);
              }),
              toggleItem(
                Icons.notifications_none,
                'Notifications',
                notifications,
                (v) {
                  setState(() => notifications = v);
                },
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.blue,
            letterSpacing: 1.2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget profileCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2B1217),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  Widget profileItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFFF2E63)),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
        ),
      ),
      subtitle: subtitle.isNotEmpty
          ? Text(subtitle, style: const TextStyle(color: Colors.white54))
          : null,
      trailing: const Icon(Icons.chevron_right, color: Colors.white54),
      onTap: () {},
    );
  }

  Widget toggleItem(
    IconData icon,
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFFF2E63)),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
        ),
      ),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}
