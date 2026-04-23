import 'package:artiora/screens/login_screen.dart';
import 'package:flutter/material.dart';

/// ================== UI CONSTANTS ==================
const Color bgColor = Color(0xFFF7F4FF);
const Color cardColor = Color(0xFFF1ECFF);
const Color primaryPurple = Color(0xFF8B6CEF);
const Color iconPurple = Color(0xFF9C89E8);
const Color textDark = Color(0xFF2E2A47);
const Color textLight = Color(0xFF8F8AAE);

/// ================== MAIN SETTINGS SCREEN ==================
class ArtistSettingsScreen extends StatelessWidget {
  const ArtistSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings & Activity',
          style: TextStyle(color: textDark, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _section('Settings', [
              _tile(context, Icons.person, 'Account', const AccountScreen()),
              _tile(
                context,
                Icons.notifications,
                'Notifications',
                const NotificationsScreen(),
                badge: '2',
              ),
              _tile(
                context,
                Icons.verified_user,
                'Privacy & Security',
                const PrivacySecurityScreen(),
              ),
            ]),

            const SizedBox(height: 22),

            _section('Activity', [
              _tile(
                context,
                Icons.access_time,
                'Your Activity',
                const ActivityScreen(),
              ),
              _tile(context, Icons.bookmark, 'Saved', const SavedScreen()),
              _tile(
                context,
                Icons.people,
                'Following',
                const FollowingScreen(),
              ),
              _tile(context, Icons.block, 'Blocked', const BlockedScreen()),
            ]),

            const SizedBox(height: 22),

            _section('More', [
              _tile(context, Icons.help_outline, 'Help', const HelpScreen()),
              _tile(context, Icons.info_outline, 'About', const AboutScreen()),
              _logoutTile(context),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(title, style: const TextStyle(color: textLight)),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    Widget screen, {
    String? badge,
  }) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconPurple),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 16, color: textDark),
              ),
            ),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  badge,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, color: textLight),
          ],
        ),
      ),
    );
  }

  Widget _logoutTile(BuildContext context) {
    return InkWell(
      onTap: () => _showLogoutDialog(context),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(Icons.power_settings_new, color: Colors.red),
            SizedBox(width: 14),
            Text('Log Out', style: TextStyle(fontSize: 16, color: Colors.red)),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}

/// ================== SUB SCREENS ==================
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Account', [
      _infoTile(Icons.person, 'Username', 'LisaArt'),
      _infoTile(Icons.email, 'Email', 'lisa@email.com'),
      _infoTile(Icons.lock, 'Password', '••••••••'),
    ]);
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Notifications', [
      _infoTile(Icons.favorite, 'Likes', 'Enabled'),
      _infoTile(Icons.comment, 'Comments', 'Enabled'),
      _infoTile(Icons.person_add, 'New Followers', 'Enabled'),
    ]);
  }
}

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Privacy & Security', [
      _infoTile(Icons.lock_outline, 'Private Account', 'Off'),
      _infoTile(Icons.verified_user, 'Two-Factor Auth', 'On'),
      _infoTile(Icons.block, 'Blocked Users', '3'),
    ]);
  }
}

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Your Activity', [
      _infoTile(Icons.remove_red_eye, 'Posts Viewed', '128'),
      _infoTile(Icons.favorite, 'Likes Given', '342'),
      _infoTile(Icons.comment, 'Comments', '76'),
    ]);
  }
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Saved', [
      _infoTile(Icons.bookmark, 'Saved Artworks', '24'),
    ]);
  }
}

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Following', [
      _infoTile(Icons.people, 'Artists Followed', '58'),
    ]);
  }
}

class BlockedScreen extends StatelessWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Blocked', [
      _infoTile(Icons.block, 'Blocked Accounts', '3'),
    ]);
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'Help', [
      _infoTile(Icons.support_agent, 'Support Email', 'support@artiora.com'),
    ]);
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _baseScreen(context, 'About', [
      _infoTile(Icons.info, 'App Version', '1.0.0'),
      _infoTile(Icons.code, 'Developer', 'Artiora Team'),
    ]);
  }
}

/// ================== COMMON UI HELPERS ==================
Widget _baseScreen(BuildContext context, String title, List<Widget> children) {
  return Scaffold(
    backgroundColor: bgColor,
    appBar: AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      title: Text(title, style: const TextStyle(color: textDark)),
      iconTheme: const IconThemeData(color: textDark),
    ),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: children),
    ),
  );
}

Widget _infoTile(IconData icon, String title, String value) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      children: [
        Icon(icon, color: iconPurple),
        const SizedBox(width: 12),
        Expanded(
          child: Text(title, style: const TextStyle(color: textDark)),
        ),
        Text(value, style: const TextStyle(color: textLight)),
      ],
    ),
  );
}
