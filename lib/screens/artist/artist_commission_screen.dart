import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ArtistCommissionScreen extends StatefulWidget {
  const ArtistCommissionScreen({super.key});

  @override
  State<ArtistCommissionScreen> createState() => _ArtistCommissionScreenState();
}

class _ArtistCommissionScreenState extends State<ArtistCommissionScreen> {
  int mainTab = 0;
  String selectedFilter = "All";

  /// 🔥 CHANGE THIS TO YOUR EXACT ACCEPT BUTTON COLOR
  final Color acceptColor = const Color(0xFFBFA2FF);

  @override
  void initState() {
    super.initState();
    print("Artist UID: ${user?.uid}");
  }

  final List<String> filters = [
    "All",
    "Updated",
    "Completed",
    "Shipped",
    "Accepted",
    "Rejected",
  ];

  /// ---------------- COMMISSION DATA ----------------
  List<Map<String, dynamic>> commissions = [
    {
      "title": "Fantasy Character",
      "client": "Aarav",
      "image": "assets/images/portraits/s3.png",
      "status": "New Request",
      "progress": 0.0,
    },
    {
      "title": "Anime Portrait",
      "client": "Riya",
      "image": "assets/images/abstract/a0.jpg",
      "status": "In Progress",
      "progress": 0.6,
    },
    {
      "title": "Landscape Art",
      "client": "Kabir",
      "image": "assets/images/landscapes/L4.webp",
      "status": "Completed",
      "progress": 1.0,
    },
    {
      "title": "Oil Painting",
      "client": "Meera",
      "image": "assets/images/portraits/s3.png",
      "status": "Shipped",
      "progress": 1.0,
    },
  ];

  final user = FirebaseAuth.instance.currentUser;

  Stream<QuerySnapshot> getOrders() {
    return FirebaseFirestore.instance
        .collection("orders")
        .where("artistId", isEqualTo: "artist123")
        .snapshots();
  }

  Future<void> updateStatus(String docId, String newStatus) async {
    await FirebaseFirestore.instance.collection('orders').doc(docId).update({
      "status": newStatus,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Projects",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E4762),
              ),
            ),
            const SizedBox(height: 20),

            /// 🔥 OUTER CAPSULE TAB
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                children: [
                  buildMainTab("Orders", 0),
                  buildMainTab("Commissions", 1),
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (mainTab == 0) buildFilterSection(),

            Expanded(
              child: mainTab == 0 ? buildOrdersList() : buildCommissionScreen(),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------------- MAIN TAB WITH GLOW ----------------
  Widget buildMainTab(String title, int index) {
    final active = mainTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => mainTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: acceptColor.withOpacity(.6),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: active
                    ? const Color(0xFF4E4762)
                    : const Color(0xFF8D86A5),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ---------------- FILTER ----------------
  Widget buildFilterSection() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final active = selectedFilter == filter;

          return GestureDetector(
            onTap: () => setState(() => selectedFilter = filter),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: active ? acceptColor.withOpacity(.3) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: acceptColor),
              ),
              child: Text(filter),
            ),
          );
        },
      ),
    );
  }

  /// ---------------- ORDERS LIST ----------------
  Widget buildOrdersList() {
    return StreamBuilder<QuerySnapshot>(
      stream: getOrders(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data!.docs;

        if (docs.isEmpty) {
          return const Center(child: Text("No Orders Yet"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(18),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data() as Map<String, dynamic>;
            final status = data["status"];
            print("Orders count: ${docs.length}");
            return Container(
              margin: const EdgeInsets.only(bottom: 22),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F3FF),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: acceptColor),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          data["image"] ?? "assets/images/digital/d6.webp",
                          width: 65,
                          height: 65,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data["artworkTitle"] ?? "Artwork",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text("Client: ${data["viewerName"] ?? "Viewer"}"),
                          ],
                        ),
                      ),

                      if (status == "Accepted" ||
                          status == "Rejected" ||
                          status == "Completed")
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: status == "Rejected"
                                ? Colors.redAccent
                                : acceptColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            status,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  if (status == "pending")
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => updateStatus(doc.id, "Rejected"),
                            child: const Text(
                              "Reject",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => updateStatus(doc.id, "Accepted"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: acceptColor,
                            ),
                            child: const Text("Accept"),
                          ),
                        ),
                      ],
                    ),

                  if (status == "Accepted")
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => updateStatus(doc.id, "Completed"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: acceptColor,
                        ),
                        child: const Text("Mark Completed"),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// ---------------- COMMISSION SCREEN ----------------
  /// ---------------- COMMISSION SCREEN ----------------
  Widget buildCommissionScreen() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        /// 🔥 PREMIUM HOW CUSTOMIZATION WORKS
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [acceptColor.withOpacity(.25), const Color(0xFFF8F3FF)],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: acceptColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "How Customization Works",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 18),
              buildStep(Icons.mark_email_read, "Client sends request"),
              buildStep(Icons.chat_bubble_outline, "Discuss & confirm idea"),
              buildStep(Icons.brush, "Artwork creation with updates"),
              buildStep(Icons.local_shipping, "Final delivery"),
            ],
          ),
        ),

        const SizedBox(height: 25),

        buildCommissionSection("New Request"),
        buildCommissionSection("In Progress"),
        buildCommissionSection("Completed"),
        buildCommissionSection("Shipped"),
      ],
    );
  }

  Widget buildStep(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: acceptColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget buildCommissionSection(String status) {
    final sectionItems = commissions.where((c) => c["status"] == status);

    if (sectionItems.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 25),
        Text(
          status,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),

        ...sectionItems.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FF),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: acceptColor),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        item["image"],
                        width: 65,
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["title"],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("Client: ${item["client"]}"),
                        ],
                      ),
                    ),
                  ],
                ),

                if (status == "In Progress") ...[
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: item["progress"],
                      minHeight: 8,
                      backgroundColor: acceptColor.withOpacity(.2),
                      valueColor: AlwaysStoppedAnimation(acceptColor),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${(item["progress"] * 100).toInt()}% Completed",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],

                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => CommissionDetailBottomSheet(
                          item: item,
                          acceptColor: acceptColor,
                        ),
                      );
                    },
                    child: Text(
                      "View Details",
                      style: TextStyle(color: acceptColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// ================= COMMISSION DETAIL SCREEN =================
/// ================= BOTTOM SHEET =================

class CommissionDetailBottomSheet extends StatelessWidget {
  final Map<String, dynamic> item;
  final Color acceptColor;

  const CommissionDetailBottomSheet({
    super.key,
    required this.item,
    required this.acceptColor,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      maxChildSize: 0.85,
      minChildSize: 0.4,
      expand: false,
      builder: (_, controller) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F3FF),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            border: Border.all(color: acceptColor),
          ),
          child: SingleChildScrollView(
            controller: controller,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HANDLE
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: acceptColor.withOpacity(.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// TITLE
                Text(
                  item["title"],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Client: ${item["client"]}",
                  style: const TextStyle(fontSize: 14),
                ),

                const SizedBox(height: 20),

                /// STATUS BOX
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: acceptColor.withOpacity(.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: acceptColor),
                      const SizedBox(width: 10),
                      Text(
                        "Status: ${item["status"]}",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                /// CUSTOMIZATION CONTENT ONLY (NO IMAGES)
                const Text(
                  "Customization Details",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),

                const SizedBox(height: 12),

                const Text(
                  "• Custom character design with requested pose\n"
                  "• Background theme chosen by client\n"
                  "• 2 revision rounds included\n"
                  "• Final artwork delivered in high resolution\n"
                  "• Delivery timeline: 5–7 working days\n"
                  "• Format: PNG + JPG",
                  style: TextStyle(height: 1.6),
                ),

                const SizedBox(height: 25),

                /// PROGRESS IF IN PROGRESS
                if (item["status"] == "In Progress") ...[
                  const Text(
                    "Work Progress",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: item["progress"],
                      minHeight: 8,
                      backgroundColor: acceptColor.withOpacity(.2),
                      valueColor: AlwaysStoppedAnimation(acceptColor),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${(item["progress"] * 100).toInt()}% Completed",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],

                const SizedBox(height: 30),

                /// CLOSE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: acceptColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Close",
                      style: TextStyle(color: Colors.white),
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
}
