import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    required this.onLogout,
  });

  static const Color primaryColor = Color(0xFF288080);
  static const Color backgroundColor = Color(0xFFF0ECE1);
  static const Color textColor = Color(0xFF202020);
  static const Color secondaryColor = Color(0xFF505250);

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _menuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE2EFEB),
          child: Icon(icon, color: primaryColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah kamu yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onLogout();
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: textColor),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 15),
              const CircleAvatar(
                radius: 52,
                backgroundColor: primaryColor,
                child: Icon(
                  Icons.person,
                  size: 58,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Montevela Guest',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'guest@montevela.com',
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Account',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              _menuItem(
                context: context,
                icon: Icons.person_outline,
                title: 'Edit Profile',
                subtitle: 'Manage your personal information',
                onTap: () => _showMessage(
                  context,
                  'Fitur Edit Profile akan dikembangkan selanjutnya.',
                ),
              ),
              _menuItem(
                context: context,
                icon: Icons.bookmark_outline,
                title: 'My Bookings',
                subtitle: 'View your reservations',
                onTap: () => _showMessage(
                  context,
                  'Fitur My Bookings belum terhubung dengan sistem reservasi.',
                ),
              ),

              const SizedBox(height: 15),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Information',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              _menuItem(
                context: context,
                icon: Icons.info_outline,
                title: 'About Montevela',
                subtitle: 'Learn more about Montevela Bali',
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Montevela Bali',
                    applicationVersion: '1.0.0',
                    applicationLegalese:
                        'Discover your luxury experience in Bali.',
                  );
                },
              ),
              _menuItem(
                context: context,
                icon: Icons.support_agent,
                title: 'Help & Support',
                subtitle: 'Get assistance and information',
                onTap: () => _showMessage(
                  context,
                  'Silakan hubungi tim Montevela untuk bantuan lebih lanjut.',
                ),
              ),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmLogout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'MONTEVELA BALI',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Luxury Experience in Bali',
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
