import 'package:artiora/screens/viewer/viewer_add_to_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ViewerExploreScreen extends StatefulWidget {
  const ViewerExploreScreen({super.key});

  @override
  State<ViewerExploreScreen> createState() => _ViewerExploreScreenState();
}

class _ViewerExploreScreenState extends State<ViewerExploreScreen> {
  int selectedCategory = 0;

  List<Map<String, dynamic>> cartItems = [];

  final TextEditingController searchController = TextEditingController();

  final List<String> categories = [
    "All",
    "Landscapes",
    "Portraits",
    "Digital",
    "Abstract",
  ];

  final List<Map<String, String>> artworks = [
    {
      "image": "assets/images/landscapes/l1.jpg",
      "category": "Landscapes",
      "title": "Golden Valley",
    },
    {
      "image": "assets/images/portraits/s3.png",
      "category": "Portraits",
      "title": "Silent Muse",
    },
    {
      "image": "assets/images/landscapes/l2.jpg",
      "category": "Landscapes",
      "title": "Mountain Breeze",
    },
    {
      "image": "assets/images/digital/d1.avif",
      "category": "Digital",
      "title": "Cyber Dreams",
    },
    {
      "image": "assets/images/portraits/s2.png",
      "category": "Portraits",
      "title": "Soft Reflection",
    },
    {
      "image": "assets/images/landscapes/l3.jpg",
      "category": "Landscapes",
      "title": "Crystal Lake",
    },
    {
      "image": "assets/images/digital/d3.png",
      "category": "Digital",
      "title": "Neon Mind",
    },
    {
      "image": "assets/images/portraits/p3.avif",
      "category": "Portraits",
      "title": "Deep Thoughts",
    },
    {
      "image": "assets/images/portraits/s1.png",
      "category": "Portraits",
      "title": "Graceful Gaze",
    },
    {
      "image": "assets/images/abstract/a2.jpg",
      "category": "Abstract",
      "title": "Color Burst",
    },
    {
      "image": "assets/images/portraits/s4.png",
      "category": "Portraits",
      "title": "Timeless Beauty",
    },
    {
      "image": "assets/images/digital/d2.png",
      "category": "Digital",
      "title": "Future Pulse",
    },
    {
      "image": "assets/images/portraits/p2.jpg",
      "category": "Portraits",
      "title": "Inner Calm",
    },
    {
      "image": "assets/images/digital/d4.png",
      "category": "Digital",
      "title": "Virtual Bloom",
    },
    {
      "image": "assets/images/abstract/a1.avif",
      "category": "Abstract",
      "title": "Abstract Harmony",
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filtered = artworks.where((art) {
      bool matchesCategory =
          selectedCategory == 0 ||
          art["category"] == categories[selectedCategory];

      bool matchesSearch =
          searchController.text.isEmpty ||
          art["category"]!.toLowerCase().contains(
            searchController.text.toLowerCase(),
          );

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FF),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            const SliverToBoxAdapter(child: SizedBox(height: 10)),
            SliverToBoxAdapter(child: _buildCategoryBar()),
            const SliverToBoxAdapter(child: SizedBox(height: 14)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverMasonryGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childCount: filtered.length,
                itemBuilder: (context, index) {
                  return _artCard(
                    filtered[index]["image"]!,
                    filtered[index]["title"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Explore",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3D3959),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Color(0xFF9B8AFB), width: 1.5),
            ),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search artworks or artists...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF9B8AFB)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Color(0xFF9B8AFB),
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final active = selectedCategory == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: active
                    ? const Color(0xFF9C7BFF)
                    : const Color(0xFFEDE7FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: active ? Colors.white : const Color(0xFF6F6A8A),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ✅ ONLY THIS PART MODIFIED
  Widget _artCard(String image, String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ArtworkDetailScreen(image: image, cartItems: cartItems),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Image.asset(image, fit: BoxFit.cover),

            // ❤️ Likes
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.favorite, size: 14, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      "245",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

            // 🔥 TITLE OVERLAY (NEW)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  ),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ArtworkDetailScreen extends StatelessWidget {
  final String image;
  final List<Map<String, dynamic>> cartItems; // 🔹 ADD THIS

  const ArtworkDetailScreen({
    super.key,
    required this.image,
    required this.cartItems, // 🔹 ADD THIS
  });

  // 🔥 Dynamic Title
  String getTitle() {
    if (image.contains("landscapes")) {
      return "Serene Landscape";
    } else if (image.contains("portraits")) {
      return "Expressive Portrait";
    } else if (image.contains("digital")) {
      return "Digital Vision";
    } else if (image.contains("abstract")) {
      return "Abstract Emotions";
    } else {
      return "Beautiful Artwork";
    }
  }

  // 🔥 Dynamic Description
  String getDescription() {
    if (image.contains("landscapes")) {
      return "A breathtaking landscape capturing nature’s peaceful beauty with soft light and rich natural tones.";
    } else if (image.contains("portraits")) {
      return "A detailed portrait highlighting human expression, emotion, and delicate artistic shading.";
    } else if (image.contains("digital")) {
      return "A modern digital creation blending imagination and technology into vibrant visual storytelling.";
    } else if (image.contains("abstract")) {
      return "An abstract artwork expressing deep emotion through bold colors, texture, and movement.";
    } else {
      return "A creative artwork designed to elevate your space with artistic elegance.";
    }
  }

  // 🔥 Dynamic Price
  String getPrice() {
    if (image.contains("landscapes")) {
      return "₹ 3,499";
    } else if (image.contains("portraits")) {
      return "₹ 2,499";
    } else if (image.contains("digital")) {
      return "₹ 5,999";
    } else if (image.contains("abstract")) {
      return "₹ 1,799";
    } else {
      return "₹ 2,000";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF4EDFF), Color(0xFFEDE3FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // ================= CONTENT =================
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ================= IMAGE SECTION =================
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(35),
                          ),
                          child: Image.asset(
                            image,
                            height: 330,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        // Soft overlay
                        Container(
                          height: 330,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(35),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.white.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),

                        // Back Button
                        Positioned(
                          top: 20,
                          left: 20,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),

                        // ❤️ Likes Widget
                        Positioned(
                          top: 20,
                          right: 20,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.favorite,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "150",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ================= DETAILS =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            getTitle(),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3D3959),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              /// PRICE
                              Text(
                                getPrice(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF7B5CFF),
                                ),
                              ),

                              /// CONTACT ARTIST BUTTON
                              InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(25),
                                      ),
                                    ),
                                    builder: (context) {
                                      return Container(
                                        padding: const EdgeInsets.all(20),
                                        height: 260,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Center(
                                              child: Text(
                                                "Contact Artist",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(height: 20),

                                            const Row(
                                              children: [
                                                Icon(
                                                  Icons.person,
                                                  color: Color(0xFF6C4DFF),
                                                ),
                                                SizedBox(width: 10),
                                                Text("Artist: Alex Rivera"),
                                              ],
                                            ),

                                            const SizedBox(height: 10),

                                            const Row(
                                              children: [
                                                Icon(
                                                  Icons.email,
                                                  color: Color(0xFF6C4DFF),
                                                ),
                                                SizedBox(width: 10),
                                                Text(
                                                  "Email: alex.art@email.com",
                                                ),
                                              ],
                                            ),

                                            const SizedBox(height: 10),

                                            const Row(
                                              children: [
                                                Icon(
                                                  Icons.phone,
                                                  color: Color(0xFF6C4DFF),
                                                ),
                                                SizedBox(width: 10),
                                                Text("+91 9321411930"),
                                              ],
                                            ),

                                            const Spacer(),

                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFF9C7BFF,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: const Text("Close"),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                borderRadius: BorderRadius.circular(25),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color.fromARGB(255, 37, 28, 82),
                                        Color.fromARGB(255, 37, 28, 75),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(25),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF6C4DFF,
                                        ).withOpacity(0.35),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(
                                        Icons.phone_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        "Contact Artist",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          const Text(
                            "About Artwork",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3D3959),
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            getDescription(),
                            style: const TextStyle(
                              fontSize: 15.5,
                              height: 1.6,
                              color: Color(0xFF6F6A8A),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ================= BOTTOM CENTER BUTTON =================
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 260,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF9C7BFF).withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C7BFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        double priceValue = double.parse(
                          getPrice()
                              .replaceAll("₹", "")
                              .replaceAll("\$", "")
                              .replaceAll(",", "") // 🔥 REMOVE COMMA
                              .trim(),
                        );

                        cartItems.add({
                          "image": image,
                          "title": getTitle(),
                          "price": priceValue,
                        });

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ViewerAddToCartScreen(cartItems: cartItems),
                          ),
                        );
                      },
                      child: const Text(
                        "Add to Collection",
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
            ],
          ),
        ),
      ),
    );
  }
}
