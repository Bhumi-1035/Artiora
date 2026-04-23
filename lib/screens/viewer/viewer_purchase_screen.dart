import 'package:artiora/screens/viewer/viewer_commission_chat_screen.dart';
import 'package:artiora/screens/viewer/viewer_order_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewerPurchasesScreen extends StatefulWidget {
  final Map<String, dynamic>? newOrder;

  const ViewerPurchasesScreen({super.key, this.newOrder});

  @override
  State<ViewerPurchasesScreen> createState() => _ViewerPurchasesScreenState();
}

class PurchaseItem {
  final String image;
  final String title;
  final String artist;
  final String date;
  final String price;
  final String status;

  PurchaseItem({
    required this.image,
    required this.title,
    required this.artist,
    required this.date,
    required this.price,
    required this.status,
  });
}

class _ViewerPurchasesScreenState extends State<ViewerPurchasesScreen> {
  int selectedTab = 0;

  List<PurchaseItem> purchases = [];

  @override
  void initState() {
    super.initState();

    // Default Orders (YOUR EXISTING ONES)

    if (widget.newOrder != null) {
      final order = widget.newOrder!;

      purchases.insert(
        0,
        PurchaseItem(
          image: order["image"]?.toString() ?? "",
          title: order["title"]?.toString() ?? "",
          artist: order["artist"]?.toString() ?? "Unknown Artist",
          date: order["date"]?.toString() ?? "",
          price: order["price"]?.toString() ?? "",
          status: order["status"]?.toString() ?? "In Progress",
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            const SizedBox(height: 16),
            _topTabs(),
            const SizedBox(height: 16),
            Expanded(
              child: selectedTab == 0 ? _purchasesList() : _commissionsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: const [
          Icon(Icons.arrow_back_ios, size: 18),
          SizedBox(width: 128),
          Text(
            'My Orders',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Spacer(),
        ],
      ),
    );
  }

  Widget _topTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [_tabButton('Purchases', 0), _tabButton('Commissions', 1)],
        ),
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    final bool isActive = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFD8C9FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  // ================= PURCHASES =================
  Widget _purchasesList() {
    final user = FirebaseAuth.instance.currentUser;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("orders")
          .where("viewerId", isEqualTo: user!.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No purchases yet"));
        }

        final orders = snapshot.data!.docs;

        return ListView.builder(
          itemCount: orders.length,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemBuilder: (context, index) {
            final data = orders[index].data() as Map<String, dynamic>;

            return _PurchaseCard(
              image: data["image"] ?? "",
              title: data["artworkTitle"] ?? "",
              artist: data["artistName"] ?? "Unknown",
              date: "",
              price: "₹${data["price"]}",
              status: data["status"] ?? "pending",
            );
          },
        );
      },
    );
  }
}

// ================= COMMISSIONS =================
Widget _commissionsList() {
  return ListView(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    children: [
      _CommissionCard(
        image: "assets/images/digital/d0.png",
        title: 'Custom Portrait',
        artist: 'Avis Pearce',
        status: 'In Progress',
        delivery: 'Expected by 30 May 2026',
      ),
      _CommissionCard(
        image: "assets/images/portraits/s3.png",
        title: 'Fantasy Landscape',
        artist: 'Nathan Lee',
        status: 'Completed',
        delivery: '',
      ),

      _CommissionCard(
        image: "assets/images/landscapes/L4.webp",
        title: 'Sci-Fi Cityscape',
        artist: 'Sophia Ramirez',
        status: 'Shipped',
        delivery: 'Expected by 15 March 2026',
      ),
    ],
  );
}

// ================= PURCHASE CARD =================
class _PurchaseCard extends StatelessWidget {
  final String image;
  final String title;
  final String artist;
  final String date;
  final String price;
  final String status;

  const _PurchaseCard({
    required this.image,
    required this.title,
    required this.artist,
    required this.date,
    required this.price,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // IMAGE PLACEHOLDER (DO NOT CHANGE)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(image, height: 70, width: 70, fit: BoxFit.cover),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  artist,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _StatusChip(status: status),
              const SizedBox(height: 6),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (status != 'Canceled') ...[
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () async {
                    final updatedOrder = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ViewerOrderDetailsScreen(
                          orderData: {
                            "image": image,
                            "title": title,
                            "artist": artist,
                            "price": price,
                            "status": status,
                          },
                        ),
                      ),
                    );

                    if (updatedOrder != null) {
                      // rebuild UI with new status
                      (context as Element).markNeedsBuild();
                    }
                  },

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFB8AFFF), // light pastel purple
                          Color(0xFF8B7FD6), // slightly darker purple
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF8B7FD6).withOpacity(0.25),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),

                    child: const Text(
                      'Track Order',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ================= COMMISSION CARD =================
class _CommissionCard extends StatelessWidget {
  final String image;
  final String title;
  final String artist;
  final String status;
  final String delivery;

  const _CommissionCard({
    required this.image,
    required this.title,
    required this.artist,
    required this.status,
    required this.delivery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            artist,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 10),

          // IMAGE PLACEHOLDER (DO NOT CHANGE)
          status == 'In Progress'
              ? Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE6FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Artwork is still in progress...",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

          const SizedBox(height: 10),

          Row(
            children: [
              _StatusChip(status: status),
              const Spacer(),
              if (delivery.isNotEmpty)
                Text(
                  delivery,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // SHOW BUTTONS ONLY FOR IN PROGRESS
          if (status == 'In Progress')
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      _showCommissionBottomSheet(context);
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'View Progress',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewerCommissionChatScreen(
                            image: image,
                            title: title,
                            artist: artist,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'Chat',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _showCommissionBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFEDE6FF), Color(0xFFD8C9FF)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// HEADER
                Row(
                  children: [
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios, size: 18),
                    ),
                    const Spacer(),
                    const Text(
                      "Commission Progress",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 30),
                  ],
                ),

                const SizedBox(height: 30),

                /// MAIN CARD
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        /// IMAGE (if available)
                        image.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.asset(
                                  image,
                                  height: 200,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                height: 200,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDE6FF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),

                        const SizedBox(height: 20),

                        Text(
                          "$title for $artist",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Artist is currently sketching your artwork based on your customization.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),

                        const SizedBox(height: 25),

                        /// PROGRESS BAR
                        Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Container(
                              height: 14,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB89CFF).withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: 0.6,
                              child: Container(
                                height: 14,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFB89CFF),
                                      Color(0xFF8B7FD6),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFB8AFFF), // light pastel purple
                                      Color(
                                        0xFF8B7FD6,
                                      ), // slightly darker purple
                                    ],
                                  ),
                                ),
                                child: const Text(
                                  "60%",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "60% Completed",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// ONLY ONE BUTTON (REQUEST UPDATE)
                        GestureDetector(
                          onTap: () {
                            Navigator.of(
                              context,
                            ).pop(); // THIS CLOSES THE BOTTOM SHEET
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFB8AFFF), Color(0xFF8B7FD6)],
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              "Cancel",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= ACTION BUTTON =================//
  Widget actionButton(String label) {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ================= STATUS CHIP =================
class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;

    switch (status) {
      case 'Completed':
        bg = const Color(0xFFDFF5E3);
        break;
      case 'Canceled':
        bg = const Color(0xFFF8D7DA);
      case 'Shipped':
        bg = const Color.fromARGB(255, 178, 227, 236);
        break;
      default:
        bg = const Color.fromARGB(255, 238, 183, 207);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(status, style: const TextStyle(fontSize: 12)),
    );
  }
}
