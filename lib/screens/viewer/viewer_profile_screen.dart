import 'dart:io';
import 'package:artiora/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ViewerProfileScreen extends StatefulWidget {
  const ViewerProfileScreen({super.key});

  @override
  State<ViewerProfileScreen> createState() => _ViewerProfileScreenState();
}

class _ViewerProfileScreenState extends State<ViewerProfileScreen> {
  String viewerName = 'Bhumi Chauhan 👑';
  String viewerEmail = 'bhumi_chauhan@gmail.com';
  String bio = 'Art enthusiast • Collector of emotions';
  int selectedTabIndex = 0; // 0 = Favorites, 1 = Comments, 2 = Purchases
  File? profileImage;
  final ImagePicker _picker = ImagePicker();

  final Color primaryPurple = const Color(0xFF7C6AED);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(), // ✅ removes bounce effect
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              20, // ✅ proper bottom spacing (no extra long scroll)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TOP BAR
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circleIcon(Icons.arrow_back, () {
                      Navigator.pop(context);
                    }),
                    _circleIcon(Icons.settings_outlined, () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ViewerSettingsScreen(),
                        ),
                      );
                    }),
                  ],
                ),

                Center(child: _profileSection()),

                const SizedBox(height: 28),
                _followStatsRow(),

                const SizedBox(height: 30),
                _sectionTitle("My Gallery"),

                const SizedBox(height: 18),
                profileTabsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= TOP ICON =================
  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 10),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: primaryPurple),
        onPressed: onTap,
      ),
    );
  }

  // ================= PROFILE =================
  Widget _profileSection() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [primaryPurple.withOpacity(.7), primaryPurple],
                ),
              ),
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                backgroundImage: profileImage != null
                    ? FileImage(profileImage!)
                    : const AssetImage('assets/images/categories/painting1.png')
                          as ImageProvider,
              ),
            ),
            GestureDetector(
              onTap: _pickProfileImage,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryPurple,
                ),
                child: const Icon(Icons.edit, size: 16, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Text(
          viewerName,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 5),
        Text(viewerEmail, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        Text(bio, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 15),

        /// EDIT PROFILE BUTTON
        GestureDetector(
          onTap: _openEditProfileSheet,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7FF),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              "Edit Profile",
              style: TextStyle(color: Color(0xFF7B7697), fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  // ================= FOLLOW STATS =================
  Widget _followStatsRow() {
    final stats = [
      {"count": "100", "label": "Followers"},
      {"count": "219", "label": "Following"},
      {"count": "8", "label": "Favorites"},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // center the row
      children: stats.map((stat) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Text(
                stat["count"]!,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // black numbers
                ),
              ),
              const SizedBox(height: 6),
              Text(
                stat["label"]!,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey, // label color
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ================= PROFILE TABS =================

  Widget profileTabsSection() {
    return Column(
      children: [
        _buildTabBar(),
        const SizedBox(height: 15),
        _buildTabContent(),
      ],
    );
  }

  // ================= SECTION TITLE =================
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildSingleTab("Favorites", 0),
          _buildSingleTab("Comments", 1),
          _buildSingleTab("Purchases", 2),
        ],
      ),
    );
  }

  Widget _buildSingleTab(String title, int index) {
    final bool isSelected = selectedTabIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF8E6CEF) : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    if (selectedTabIndex == 0) {
      return _favoritesSection();
    } else if (selectedTabIndex == 1) {
      return _commentsSection();
    } else {
      return _purchasesSection();
    }
  }

  // ================= FAVORITES SECTION =================

  Widget _favoritesSection() {
    final List<String> favoriteImages = [
      'assets/images/curated/c1.jpg',
      'assets/images/curated/c2.jpg',
      'assets/images/curated/c3.jpg',
      'assets/images/landscapes/l2.jpg',
      'assets/images/landscapes/L4.webp',
      'assets/images/digital/d4.png',
      'assets/images/portraits/p1.png',
      'assets/images/portraits/p3.avif',
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: favoriteImages.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(favoriteImages[index], fit: BoxFit.cover),
              ),
              Positioned(
                bottom: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        "${200 + index * 13}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= COMMENTS SECTION =================

  Widget _commentsSection() {
    final List<Map<String, String>> comments = [
      {
        "name": "Ananya Sharma",
        "comment": "This artwork is absolutely breathtaking!",
        "time": "2h ago",
      },
      {
        "name": "Rohit Mehta",
        "comment": "The detailing is insane 😍 Loved it!",
        "time": "5h ago",
      },
      {
        "name": "Priya Kapoor",
        "comment": "This deserves more appreciation 👏",
        "time": "1 day ago",
      },
    ];

    return Column(
      children: comments.map((comment) {
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFF8E6CEF),
                child: Text(
                  comment["name"]![0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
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
                        Text(
                          comment["name"]!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          comment["time"]!,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      comment["comment"]!,
                      style: const TextStyle(
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const [
                        Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 15),
                        Icon(Icons.reply, size: 18, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  List<Map<String, String>> purchases = []; // Add dummy data here if needed

  Widget _purchasesSection() {
    if (purchases.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: const [
            Icon(Icons.shopping_bag_outlined, size: 50, color: Colors.black),
            SizedBox(height: 10),
            Text(
              "No Purchases Yet",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: purchases.map((item) {
        return ListTile(
          leading: const Icon(Icons.image),
          title: Text(item['title'] ?? ""),
          subtitle: Text("₹${item['price']}"),
        );
      }).toList(),
    );
  }

  // ================= EDIT PROFILE =================
  void _openEditProfileSheet() {
    final nameController = TextEditingController(text: viewerName);
    final emailController = TextEditingController(text: viewerEmail);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 25,
            bottom: MediaQuery.of(context).viewInsets.bottom + 25,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Drag Indicator
              Center(
                child: Container(
                  height: 5,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Edit Profile",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6A1B9A),
                ),
              ),

              const SizedBox(height: 25),

              /// Name Field
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  filled: true,
                  fillColor: const Color(0xFFF3E5F5),
                  prefixIcon: const Icon(
                    Icons.person_outline,
                    color: Color(0xFF8E24AA),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// Email Field
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  filled: true,
                  fillColor: const Color(0xFFFCE4EC),
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: Color(0xFFD81B60),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// Save Button (Pink + Lavender Gradient)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.purpleAccent,
                  ),
                  onPressed: () {
                    setState(() {
                      viewerName = nameController.text;
                      viewerEmail = emailController.text;
                    });
                    Navigator.pop(context);
                  },
                  child: Ink(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFCE93D8), // light lavender
                          Color(0xFFD81B60), // pink
                        ],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: const Center(
                      child: Text(
                        "Save Changes",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // ================= IMAGE PICKER =================
  Future<void> _pickProfileImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }
}

class ViewerSettingsScreen extends StatefulWidget {
  const ViewerSettingsScreen({super.key});

  @override
  State<ViewerSettingsScreen> createState() => _ViewerSettingsScreenState();
}

class _ViewerSettingsScreenState extends State<ViewerSettingsScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;

  final Color primaryLavender = const Color(0xFF8E7CC3);
  final Color lightLavender = const Color(0xFFF3EFFF);

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = darkModeEnabled
        ? const Color(0xFF1E1B2E)
        : Colors.white;

    final Color cardColor = darkModeEnabled
        ? const Color(0xFF2A2540)
        : lightLavender;

    final Color textColor = darkModeEnabled ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 28),

          /// SETTINGS (CENTERED)
          _sectionTitle("Settings", centered: true),

          _tile(
            icon: Icons.person_outline,
            title: "Account",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const AccountScreen()),
          ),

          _tile(
            icon: Icons.lock_outline,
            title: "Privacy & Security",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const PrivacyScreen()),
          ),

          const SizedBox(height: 25),

          /// ACTIVITY
          _sectionTitle("Activity"),

          _tile(
            icon: Icons.history,
            title: "Your Activity",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const ActivityScreen()),
          ),

          _tile(
            icon: Icons.bookmark_border,
            title: "Saved",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const SavedScreen()),
          ),

          _tile(
            icon: Icons.people_outline,
            title: "Following",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const FollowingScreen()),
          ),

          _tile(
            icon: Icons.block,
            title: "Blocked",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const BlockedScreen()),
          ),

          const SizedBox(height: 25),

          /// MORE
          _sectionTitle("More"),

          _tile(
            icon: Icons.help_outline,
            title: "Help",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const HelpScreen()),
          ),

          _tile(
            icon: Icons.info_outline,
            title: "About",
            cardColor: cardColor,
            textColor: textColor,
            onTap: () => _openScreen(context, const AboutScreen()),
          ),

          const SizedBox(height: 15),

          /// NOTIFICATIONS
          _tile(
            icon: Icons.notifications_none,
            title: "Notifications",
            cardColor: cardColor,
            textColor: textColor,
            trailingWidget: Switch(
              value: notificationsEnabled,
              activeThumbColor: primaryLavender,
              onChanged: (val) {
                setState(() {
                  notificationsEnabled = val;
                });
              },
            ),
          ),

          /// DARK MODE
          _tile(
            icon: Icons.dark_mode_outlined,
            title: "Dark Mode",
            cardColor: cardColor,
            textColor: textColor,
            trailingWidget: Switch(
              value: darkModeEnabled,
              activeThumbColor: primaryLavender,
              onChanged: (val) {
                setState(() {
                  darkModeEnabled = val;
                });
              },
            ),
          ),

          const SizedBox(height: 25),

          /// LOGOUT (UNCHANGED)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              leading: const Icon(Icons.power_settings_new, color: Colors.red),
              title: const Text(
                "Log Out",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => _showLogoutDialog(context),
            ),
          ),
        ],
      ),
    );
  }

  void _openScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Widget _sectionTitle(String text, {bool centered = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: centered
          ? Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryLavender,
                ),
              ),
            )
          : Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryLavender,
              ),
            ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required Color cardColor,
    required Color textColor,
    Widget? trailingWidget,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: primaryLavender),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w500, color: textColor),
        ),
        trailing:
            trailingWidget ??
            Icon(Icons.arrow_forward_ios, size: 16, color: primaryLavender),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }
}

//// ---------------- DUMMY SCREENS ----------------

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Account", ["Username", "Email", "Password"]);
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Privacy & Security", [
      "Private Account",
      "Two-Factor Authentication",
      "Blocked Users",
    ]);
  }
}

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Your Activity", [
      "Posts Viewed",
      "Likes Given",
      "Comments",
    ]);
  }
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Saved", ["Saved Artworks"]);
  }
}

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Following", ["Artists Followed"]);
  }
}

class BlockedScreen extends StatelessWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Blocked", ["Blocked Accounts"]);
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("Help", ["FAQs", "Contact Support"]);
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _simpleScreen("About", ["App Version 1.0", "Terms & Conditions"]);
  }
}

/// Reusable simple layout
Widget _simpleScreen(String title, List<String> items) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(items[index]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        );
      },
    ),
  );
}
