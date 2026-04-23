import 'package:flutter/material.dart';
import 'artist_commission_screen.dart';
import 'artist_upload_screen.dart';
import 'artist_connect_screen.dart';
import 'artist_profile_screen.dart';
import 'artist_settings_screen.dart';

class ArtistHomeScreen extends StatefulWidget {
  const ArtistHomeScreen({super.key});

  @override
  State<ArtistHomeScreen> createState() => _ArtistHomeScreenState();
}

class _ArtistHomeScreenState extends State<ArtistHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _getScreen()),
      bottomNavigationBar: _bottomNav(), // ✅ UNCHANGED
    );
  }

  Widget _getScreen() {
    switch (_currentIndex) {
      case 0:
        return _home();
      case 1:
        return const ArtistCommissionScreen();
      case 2:
        return const ArtistUploadScreen();
      case 3:
        return const ArtistConnectScreen();
      case 4:
        return const ArtistProfileScreen();
      default:
        return _home();
    }
  }

  // ================= NEW HOME UI =================
  Widget _home() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _welcomeCard(),
          const SizedBox(height: 24),

          _performanceOverview(),
          const SizedBox(height: 30),
          _topButtons(),
          const SizedBox(height: 30),
          _growthSection(),
          const SizedBox(height: 28),
          _recentOrders(),
          const SizedBox(height: 30),
          _topArtworkSection(),

          const SizedBox(height: 30),
          _recentMessagesSection(),
          const SizedBox(height: 30),

          _monthlyTargetSection(),
          const SizedBox(height: 30),

          _achievementSection(),
        ],
      ),
    );
  }

  // ================= WELCOME CARD =================
  Widget _welcomeCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Welcome + Settings Row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Welcome back",
                    style: TextStyle(
                      fontSize: 16, // smaller size
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(
                        255,
                        107,
                        105,
                        123,
                      ), // fresh darkish color
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Lisa",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // pure black
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              icon: const Icon(Icons.settings, color: Color(0xFF2E2A47)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ArtistSettingsScreen(),
                  ),
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 22),

        // 🔹 Stats Grid (unchanged)
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 2.3,
          children: const [
            _StatBox("Total artworks", "48", Icons.palette, Color(0xFFD9D6FF)),
            _StatBox("Followers", "1.2K", Icons.person, Color(0xFFFFD6E7)),
            _StatBox(
              "Likes",
              "8.4K",
              Icons.favorite,
              Color.fromARGB(255, 206, 239, 228),
            ),
            _StatBox("Earnings", "₹24K", Icons.trending_up, Color(0xFFD6F0FF)),
          ],
        ),
      ],
    );
  }

  // ================= TOP ICONS =================
  Widget _topButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Actions",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFEDE7FF), Color(0xFFF8F5FF)],
            ),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _TopIcon(icon: Icons.palette, label: 'For You', active: true),
              _TopIcon(icon: Icons.person_add, label: 'Following'),
              _TopIcon(icon: Icons.search, label: 'Explore'),
              _TopIcon(icon: Icons.notifications, label: 'Notifications'),
              _TopIcon(icon: Icons.person, label: 'Profile', badge: true),
            ],
          ),
        ),
      ],
    );
  }

  // ================= PERFORMANCE =================
  Widget _performanceOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "🔥 Performance Overview",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 240,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            image: const DecorationImage(
              image: AssetImage("assets/images/performance.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _PerformanceBox("9.2K", "Views"),
                  _PerformanceBox("2.1K", "Likes"),
                  _PerformanceBox("22%", "Engagement"),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ================= GROWTH =================
  Widget _growthSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Your Growth",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 230,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: Image.asset(
              "assets/images/growth.png", // 🔥 PUT YOUR GRAPH IMAGE HERE
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  Widget _recentOrders() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "🎨 Recent Orders",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),

        _orderCard(
          image: "assets/images/portraits/s3.png",
          title: "Starlight Dreamer",
          buyer: "Amelia Clark",
          amount: "₹8,000",
          status: "Completed",
        ),

        const SizedBox(height: 14),

        _orderCard(
          image: "assets/images/digital/d0.png",
          title: "Ethereal Blossom",
          buyer: "Jacob Patel",
          amount: "₹4,500",
          status: "In Progress",
        ),

        const SizedBox(height: 14),

        _orderCard(
          image: "assets/images/landscapes/L4.webp",
          title: "Misty Woods",
          buyer: "Olivia Sharma",
          amount: "₹5,400",
          status: "Shipped",
        ),
      ],
    );
  }

  Widget _topArtworkSection() {
    // Sample list of top artworks (replace with your images)
    final List<Map<String, String>> topArtworks = [
      {"image": "assets/images/portraits/p6.jpg", "label": "Trending"},
      {"image": "assets/images/digital/d7.png", "label": "Popular"},
      {"image": "assets/images/portraits/p2.jpg", "label": "Most Liked"},
      {"image": "assets/images/digital/d1.avif", "label": "Top Rated"},
      {"image": "assets/images/digital/d4.png", "label": "9.2K Views"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Top Performing Artwork",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 260,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: topArtworks.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final artwork = topArtworks[index];
              return Container(
                width: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: AssetImage(artwork["image"]!),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Container(
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.5),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7B5CFA).withOpacity(0.8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      artwork["label"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _recentMessagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recent Messages",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),

        _messageTile(
          "assets/images/artist/arts2.png",
          "Riya",
          "Loved your artwork! Can we discuss custom size?",
          "2m",
        ),
        const SizedBox(height: 14),

        _messageTile(
          "assets/images/portraits/p1.jpg",
          "Aman",
          "Is this available in digital format?",
          "10m",
        ),
        const SizedBox(height: 14),

        _messageTile(
          "assets/images/portraits/s2.png",
          "Sara",
          "Can you customise background color?",
          "1h",
        ),
      ],
    );
  }

  Widget _messageTile(String image, String name, String message, String time) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE6DEFF), // soft lavender border
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // PROFILE WITH BORDER
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFB28CF6), width: 2),
            ),
            child: CircleAvatar(radius: 26, backgroundImage: AssetImage(image)),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xFF2E2A47),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      time,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _monthlyTargetSection() {
    double progress = 0.48;
    int percentage = (progress * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF4F0FF), Color(0xFFEDE7FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Monthly Sales Goal",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E2A47),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "₹24,000 earned out of ₹50,000",
            style: TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 18),

          Stack(
            children: [
              Container(
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 14,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7B5CFA), Color(0xFFB28CF6)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x667B5CFA),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "$percentage% Completed",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF7B5CFA),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _achievementSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Achievements",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _achievementCard(
                "🏅",
                "Rising Artist",
                "Trending this week",
                const [Color(0xFFEDE7FF), Color(0xFFD9C8FF)],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _achievementCard(
                "🔥",
                "1K Followers",
                "Fast growing platform",
                const [Color(0xFFFFE5EC), Color(0xFFFFC2D1)],
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        _achievementCard("🎨", "10+ Sales", "Successful commissions", const [
          Color(0xFFE3F2FD),
          Color(0xFFD0E8FF),
        ]),
      ],
    );
  }

  Widget _achievementCard(
    String icon,
    String title,
    String subtitle,
    List<Color> colors,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF2E2A47),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM NAV (UNCHANGED) =================
  Widget _bottomNav() {
    return SizedBox(
      height: 78,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: _NavBarClipper(),
              child: Container(
                height: 62,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1F1F2E), Color(0xFF2C2C3E)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _navItem(Icons.home, 'Home', 0),
                    _navItem(Icons.shopping_bag_sharp, 'Order', 1),
                    const SizedBox(width: 48),
                    _navItem(Icons.handshake, 'Connect', 3),
                    _navItem(Icons.person, 'Profile', 4),
                  ],
                ),
              ),
            ),
          ),
          Positioned(bottom: 22, child: _centerAddButton()),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: isActive ? Colors.white : Colors.white54),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? Colors.white : Colors.white54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _centerAddButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = 2; // Opens ArtistUploadScreen
        });
      },
      child: Container(
        height: 56,
        width: 56,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFF7B5CFA), Color(0xFFB28CF6)],
          ),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// ================= SMALL WIDGETS =================

class _StatBox extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatBox(this.title, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2E2A47)),
          const SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12)),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PerformanceBox extends StatelessWidget {
  final String value;
  final String label;

  const _PerformanceBox(this.value, this.label);

  Color _getColor() {
    if (label == "Views") return const Color(0xFFE6E1FF);
    if (label == "Likes") return const Color(0xFFFFE4F1);
    return const Color(0xFFE4F7F2); // Engagement
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      decoration: BoxDecoration(
        color: _getColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E2A47),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B6885)),
          ),
        ],
      ),
    );
  }
}

Widget _orderCard({
  required String image,
  required String title,
  required String buyer,
  required String amount,
  required String status,
}) {
  Color statusBg;
  Color statusText;

  if (status == "Completed") {
    statusBg = const Color(0xFFDFF5EC);
    statusText = const Color(0xFF1F9D67);
  } else if (status == "Shipped") {
    statusBg = const Color(0xFFE3F2FD); // 🔵 Soft blue
    statusText = const Color(0xFF1976D2); // Blue text
  } else {
    statusBg = const Color(0xFFFFE6F2); // 🌸 Soft pink
    statusText = const Color(0xFFC2185B);
  }

  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 18, offset: Offset(0, 6)),
      ],
    ),
    child: Row(
      children: [
        // 🔥 SMALL SQUARE IMAGE
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 60,
            width: 60,
            color: const Color(0xFFF3F0FF),
            child: Image.asset(image, fit: BoxFit.cover),
          ),
        ),

        const SizedBox(width: 14),

        // TEXT SECTION
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E2A47),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                buyer,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 6),
              Text(
                "₹$amount",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7B5CFA),
                ),
              ),
            ],
          ),
        ),

        // STATUS BADGE
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusBg,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            status,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: statusText,
            ),
          ),
        ),
      ],
    ),
  );
}

class _NavBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 0);
    path.lineTo(size.width * 0.35, 0);
    path.quadraticBezierTo(size.width * 0.40, 0, size.width * 0.42, 18);
    path.arcToPoint(
      Offset(size.width * 0.58, 18),
      radius: const Radius.circular(30),
      clockwise: false,
    );
    path.quadraticBezierTo(size.width * 0.60, 0, size.width * 0.65, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _TopIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final bool badge;

  const _TopIcon({
    required this.icon,
    required this.label,
    this.active = false,
    this.badge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                gradient: active
                    ? const LinearGradient(
                        colors: [Color(0xFFB28CF6), Color(0xFFD9C8FF)],
                      )
                    : const LinearGradient(
                        colors: [Colors.white, Colors.white],
                      ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: active
                    ? const [
                        BoxShadow(
                          color: Color(0x55B28CF6),
                          blurRadius: 18,
                          offset: Offset(0, 8),
                        ),
                      ]
                    : [],
              ),
              child: Icon(
                icon,
                size: 28,
                color: active ? Colors.white : const Color(0xFF8E82C9),
              ),
            ),
            if (badge)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  height: 16,
                  width: 16,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '3',
                      style: TextStyle(color: Colors.white, fontSize: 9),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF2E2A47)),
        ),
      ],
    );
  }
}
