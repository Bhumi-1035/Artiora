import 'package:artiora/screens/viewer/viewer_add_to_cart_screen.dart';
import 'package:artiora/screens/viewer/viewer_purchase_screen.dart';
import 'package:artiora/screens/viewer/viewer_profile_screen.dart';
import 'package:artiora/screens/viewer/viewer_explore_screen.dart';
import 'package:artiora/screens/viewer/viewer_creation_screen.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class ViewerHomeScreen extends StatefulWidget {
  final int initialIndex;
  final Map<String, dynamic>? newOrder;

  const ViewerHomeScreen({super.key, this.initialIndex = 0, this.newOrder});

  @override
  State<ViewerHomeScreen> createState() => _ViewerHomeScreenState();
}

class _ViewerHomeScreenState extends State<ViewerHomeScreen> {
  int _currentIndex = 0;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  List<Map<String, dynamic>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FF),
      body: SafeArea(child: _getScreen()),
      bottomNavigationBar: ViewerBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }

  Widget _getScreen() {
    switch (_currentIndex) {
      case 0:
        return _home();
      case 1:
        return const ViewerExploreScreen();
      case 2:
        return const ViewerCreationScreen();
      case 3:
        return ViewerPurchasesScreen(newOrder: widget.newOrder);

      case 4:
        return const ViewerProfileScreen();
      default:
        return _home();
    }
  }

  Widget _home() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topHeader(),
              const SizedBox(height: 24),
              _artHighlightsBanner(),

              const SizedBox(height: 36),
              _homeActionCards(),

              const SizedBox(height: 28),
              connectToArtistBanner(),

              const SizedBox(height: 28),
              _discoverCollections(),

              const SizedBox(height: 28),
              _upcomingAuctions(),

              const SizedBox(height: 28),
              _popularSection(),

              const SizedBox(height: 28),
              _premiumExclusiveSection(), // 👈 ADD THIS

              const SizedBox(height: 28),
              _curatedCreationsSection(), // 👈 ADD THIS

              const SizedBox(height: 28),
              _challengesSection(),

              const SizedBox(height: 28),

              // 👇 ADD PREMIUM STRIP HERE
              const Positioned(
                left: 16,
                right: 16,
                bottom: 85,
                child: PremiumBottomStrip(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= LARGE CATEGORY CARD =================
  Widget _topHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // 🔹 App Logo Image
                Image.asset(
                  "assets/images/categories/painting1.png", // <-- replace with your image
                  height: 34,
                  width: 34,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 10),

                // 🔹 App Name
                const Text(
                  "ARTiORA",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // 🔹 Subtitle
            const Text(
              "Sketch • Connect • Create",
              style: TextStyle(fontSize: 14, color: Colors.deepPurple),
            ),
          ],
        ),

        // 🔹 Add to Cart Icon
        IconButton(
          icon: const Icon(Icons.shopping_cart_checkout, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ViewerAddToCartScreen(cartItems: cartItems),
              ),
            );
          },
        ),
      ],
    );
  }

  // ================= ART HIGHLIGHTS BANNER =================
  Widget _artHighlightsBanner() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Today's Spotlight",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 18),

        Container(
          height: 250,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset("assets/images/digital/d0.png", fit: BoxFit.cover),

                // soft artistic overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        Colors.black.withOpacity(0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                Positioned(
                  left: 24,
                  bottom: 28,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Ethereal Silence",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "By Featured Artist",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _homeActionCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 9),
      child: Row(
        children: [
          _buildCard(
            icon: Icons.trending_up_rounded,
            title: "Trending",
            subtitle: "Popular artworks",
            gradientColors: [const Color(0xFFEADCF8), const Color(0xFFD7C4F3)],
            iconColor: const Color(0xFF7B4BB7),
          ),
          const SizedBox(width: 12),
          _buildCard(
            icon: Icons.groups_rounded,
            title: "Community",
            subtitle: "Join artists",
            gradientColors: [const Color(0xFFDFF5E1), const Color(0xFFC7EACB)],
            iconColor: const Color(0xFF2F8F46),
          ),
          const SizedBox(width: 12),
          _buildCard(
            icon: Icons.auto_awesome_rounded,
            title: "Featured",
            subtitle: "Editor's picks",
            gradientColors: [
              const Color.fromARGB(255, 240, 195, 230),
              const Color.fromARGB(255, 218, 109, 182),
            ],
            iconColor: const Color.fromARGB(255, 227, 83, 172),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradientColors,
    required Color iconColor,
  }) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isPressed ? 0.96 : 1,
          duration: const Duration(milliseconds: 120),
          child: Container(
            height: 130,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors,
              ),
              boxShadow: [
                BoxShadow(
                  color: gradientColors.last.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white.withOpacity(0.7),
                      child: Icon(icon, size: 20, color: iconColor),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: Colors.grey.shade700,
                    ),
                  ],
                ),

                const Spacer(),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= CONNECT TO ARTIST IMAGE BANNER =================
  Widget connectToArtistBanner() {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to connect / artist screen
      },
      child: Container(
        width: double.infinity,
        height: 110, // matches banner proportions
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            "assets/images/banner/v2CWA.png",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  // ================= DISCOVER COLLECTIONS =================
  Widget _discoverCollections() {
    final List<Map<String, String>> collections = [
      {"title": "Wildlife", "image": "assets/images/portraits/P0.png"},
      {"title": "Landscapes", "image": "assets/images/landscapes/l2.jpg"},
      {"title": "Abstract", "image": "assets/images/abstract/a6.png"},
      {"title": "Digital Art", "image": "assets/images/digital/d6.webp"},
      {"title": "Portraits", "image": "assets/images/portraits/s3.png"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Discover Collections",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 170,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: collections.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final item = collections[index];

              return Container(
                width: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB39DDB).withOpacity(0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      // Background Image
                      Positioned.fill(
                        child: Image.asset(item["image"]!, fit: BoxFit.cover),
                      ),

                      // Gradient Overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.3),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Title Text
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Text(
                          item["title"]!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ================= UPCOMING AUCTIONS =================
  Widget _upcomingAuctions() {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to auction screen
      },
      child: Container(
        width: double.infinity,
        height: 110, // matches banner proportions
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10), // ✅ SAME AS BANNER
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            "assets/images/banner/UPA1.png",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  // ================= POPULAR SECTION =================
  Widget _popularSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              Icon(Icons.favorite, color: Color.fromARGB(255, 228, 167, 204)),
              SizedBox(width: 8),
              Text(
                "Popular Artworks",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3D3959),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        SizedBox(
          height: 260,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildPopularCard(
                image: "assets/images/digital/d1.avif",
                bottomLikes: "120",
                name: "Mia Johnson",
                followers: "12.5k followers",
              ),
              _buildPopularCard(
                image: "assets/images/portraits/p2.jpg",
                bottomLikes: "110",
                name: "Emily Davis",
                followers: "7.8k followers",
              ),
              const SizedBox(width: 16),
              _buildPopularCard(
                image: "assets/images/landscapes/l3.jpg",
                bottomLikes: "90",
                name: "James Carter",
                followers: "9.7k followers",
              ),
              const SizedBox(width: 16),
              _buildPopularCard(
                image: "assets/images/portraits/s4.png",
                bottomLikes: "150",
                name: "Laura Adams",
                followers: "8.5k followers",
              ),
              const SizedBox(width: 16),
              _buildPopularCard(
                image: "assets/images/abstract/a1.avif",
                bottomLikes: "200",
                name: "Sarah Williams",
                followers: "10.2k followers",
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPopularCard({
    required String image,
    required String bottomLikes,
    required String name,
    required String followers,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                image,
                width: 170,
                height: 190,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, size: 14, color: Colors.purple),
                    const SizedBox(width: 4),
                    Text(
                      bottomLikes,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF3D3959),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          followers,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }

  // ================= PREMIUM EXCLUSIVE SECTION =================
  Widget _premiumExclusiveSection() {
    final List<String> premiumImages = [
      "assets/images/premium/premium1.jpg",
      "assets/images/premium/premium2.jpg",
      "assets/images/premium/premium3.jpg",
      "assets/images/premium/premium6.jpg",
      "assets/images/premium/premium4.jpg",
      "assets/images/premium/premium5.jpg",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            SizedBox(width: 8),
            Text(
              "👑 Premium Exclusive Art",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C2C2C),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: premiumImages.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PremiumPreviewScreen(imagePath: premiumImages[index]),
                    ),
                  );
                },
                child: Container(
                  width: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      children: [
                        // Image
                        Positioned.fill(
                          child: Image.asset(
                            premiumImages[index],
                            fit: BoxFit.cover,
                          ),
                        ),

                        // Dark premium overlay
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.withOpacity(0.6),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Crown + Label
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD4AF37),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.workspace_premium,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "PREMIUM",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Bottom subtle text
                        const Positioned(
                          bottom: 14,
                          left: 14,
                          child: Text(
                            "Exclusive Drop",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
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

  // ================= CURATED CREATIONS (MODERN LUXURY REDESIGN) =================
  Widget _curatedCreationsSection() {
    final List<Map<String, dynamic>> curatedArts = [
      {
        "image": "assets/images/curated/c1.jpg",
        "artist": "Aarav Mehta",
        "likes": "1.2k",
        "isPremium": false,
      },
      {
        "image": "assets/images/curated/c2.jpg",
        "artist": "Neha Verma",
        "likes": "2.8k",
        "isPremium": true,
      },
      {
        "image": "assets/images/curated/c7.jpg",
        "artist": "Ishika Rathore",
        "likes": "980",
        "isPremium": false,
      },
      {
        "image": "assets/images/curated/c4.jpg",
        "artist": "Diya Kapoor",
        "likes": "980",
        "isPremium": true,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Curated Creations",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2C2C2C),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 22),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: curatedArts.length,
          itemBuilder: (context, index) {
            final item = curatedArts[index];
            final bool isPremium = item["isPremium"];

            return GestureDetector(
              onTap: () {
                if (isPremium) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PremiumPreviewScreen(imagePath: item["image"]),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          FullImageViewScreen(imagePath: item["image"]),
                    ),
                  );
                }
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    colors: isPremium
                        ? [const Color(0xFFFFF6D6), const Color(0xFFFFFDF5)]
                        : [const Color(0xFFF7F8FF), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // IMAGE WITH DEPTH
                    Container(
                      height: 95,
                      width: 95,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: isPremium
                                ? const Color(0xFFD4AF37).withOpacity(0.4)
                                : Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(item["image"], fit: BoxFit.cover),
                      ),
                    ),

                    const SizedBox(width: 20),

                    // DETAILS SECTION
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item["artist"],
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1E1E1E),
                                  ),
                                ),
                              ),

                              // PREMIUM CHIP
                              if (isPremium)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFD4AF37),
                                        Color(0xFFB8860B),
                                      ],
                                    ),
                                  ),
                                  child: const Text(
                                    "PREMIUM",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Text(
                            isPremium
                                ? "Exclusive Circular Collection"
                                : "Curated Artist Selection",
                            style: TextStyle(
                              fontSize: 13,
                              color: isPremium
                                  ? const Color(0xFFB8860B)
                                  : Colors.grey.shade600,
                            ),
                          ),

                          const SizedBox(height: 14),

                          // LIKE PILL
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.favorite,
                                  size: 16,
                                  color: Colors.redAccent,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  item["likes"],
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ================= CHALLENGES =================
  Widget _challengesSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFFD6C9FF), Color(0xFFF2EEFF)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Suggested Challenge",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text("Try sketching with only 5 colors today!"),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text("Save"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Explore More"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const QuickAction({
    super.key,
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 54,
          width: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: active ? Colors.deepPurple : Colors.white.withOpacity(0.7),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: active ? Colors.white : Colors.deepPurple),
        ),
        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}

// ================= PREMIUM PREVIEW SCREEN (ARTIORA STYLE) =================
class PremiumPreviewScreen extends StatelessWidget {
  final String imagePath;

  const PremiumPreviewScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(child: Image.asset(imagePath, fit: BoxFit.cover)),

          // Soft Blur Overlay
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: const Color(0xFF6C63FF).withOpacity(0.25),
              ),
            ),
          ),

          // Premium Glass Card
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.25),
                    Colors.white.withOpacity(0.10),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1.2,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("👑", style: TextStyle(fontSize: 52)),
                  const SizedBox(height: 12),

                  const Text(
                    "Premium Exclusive",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    "Unlock this artwork in high quality\nand enjoy exclusive access.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  const SizedBox(height: 24),

                  // Unlock Button
                  SizedBox(
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: () {
                        // Navigate to premium subscription screen
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.fromARGB(255, 125, 97, 226),
                              Color.fromARGB(255, 30, 15, 76),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromARGB(
                                255,
                                125,
                                97,
                                226,
                              ).withOpacity(0.4),
                              blurRadius: 12,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Unlock Premium",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Maybe Later",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Close Button
          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= FULL IMAGE VIEW (FREE) =================
class FullImageViewScreen extends StatelessWidget {
  final String imagePath;

  const FullImageViewScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(child: Image.asset(imagePath, fit: BoxFit.contain)),
          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

class PremiumBottomStrip extends StatelessWidget {
  const PremiumBottomStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PremiumSubscriptionScreen()),
        );
      },
      child: Container(
        height: 65,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 220, 205, 247), // deeper lavender
              Color.fromARGB(255, 37, 22, 62),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF9575CD).withOpacity(0.6),
              blurRadius: 25,
              spreadRadius: 2,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            // Gold accent circle
            Container(
              height: 40,
              width: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFFFFE082), Color(0xFFFFC107)],
                ),
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 15),

            const Expanded(
              child: Text(
                "Go Premium – Unlock Exclusive Artworks",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),

            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }
}

class PremiumSubscriptionScreen extends StatelessWidget {
  const PremiumSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // Close Button
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white.withOpacity(0.7),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Go Premium",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Unlock the full Artiora experience!",
                  style: TextStyle(fontSize: 18, color: Colors.black87),
                ),

                const SizedBox(height: 30),

                // FEATURES
                _feature("Ad-free browsing"),
                _feature("Exclusive artist content"),
                _feature("Early access to auctions"),
                _feature("High-quality downloads"),
                _feature("Dedicated support"),

                const SizedBox(height: 35),

                // PRICING BOXES
                Row(
                  children: [
                    _priceBox("Monthly", "₹499/month", false),
                    const SizedBox(width: 12),
                    _priceBox("Yearly", "₹3,999/year", true),
                    const SizedBox(width: 12),
                    _priceBox("Lifetime", "₹9,999", false),
                  ],
                ),

                const SizedBox(height: 35),

                // SUBSCRIBE BUTTON
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFB39DDB),
                        Color.fromARGB(255, 47, 30, 76),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Subscribe Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Cancel anytime.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),

                const SizedBox(height: 10),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Terms of Service",
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    Text(
                      "Privacy Policy",
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _feature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Container(
            height: 24,
            width: 24,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: Color(0xFF9575CD)),
              ),
            ),
            child: const Icon(Icons.check, size: 16, color: Color(0xFF9575CD)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _priceBox(String title, String price, bool bestValue) {
    return Expanded(
      child: Container(
        height: 130,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB39DDB), Color(0xFF9575CD)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (bestValue)
              const Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text(
                  "Best Value",
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              price,
              style: const TextStyle(fontSize: 14, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  static Widget feature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 18, color: Color(0xFF9575CD)),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  static Widget priceBox(String title, String price, bool highlight) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: highlight ? const Color(0xFF9575CD) : const Color(0xFFEDE7F6),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: highlight ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              price,
              style: TextStyle(
                color: highlight ? Colors.white : Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ====================== VIEWER NAVBAR (FIXED) ======================
class ViewerBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const ViewerBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // 🔲 BLACK NAVBAR
          Container(
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(Icons.home, "Home", 0),
                _navItem(Icons.search, "Explore", 1),

                const SizedBox(width: 48), // center bag space

                _navItem(Icons.shopping_bag_outlined, " Purchase", 3),
                _navItem(Icons.person, "Profile", 4),
              ],
            ),
          ),

          // 🎯 FLOATING CENTER BAG
          Positioned(
            bottom: 4,
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) {
                    return const ViewerCreationScreen(); // ✅ YOUR EXISTING SCREEN
                  },
                );
              },
              child: Container(
                height: 105,
                width: 105,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB69CFF).withOpacity(0.15),
                      blurRadius: 12,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/images/navbar/bag_add1.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30, color: isActive ? Colors.white : Colors.grey),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isActive
                  ? const Color(0xFF4B3F72)
                  : const Color(0xFF9A94B8),
            ),
          ),
        ],
      ),
    );
  }
}
