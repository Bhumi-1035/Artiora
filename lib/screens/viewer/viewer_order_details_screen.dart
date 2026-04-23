import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewerOrderDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> orderData;

  const ViewerOrderDetailsScreen({super.key, required this.orderData});

  @override
  State<ViewerOrderDetailsScreen> createState() =>
      _ViewerOrderDetailsScreenState();
}

class _ViewerOrderDetailsScreenState extends State<ViewerOrderDetailsScreen> {
  int currentStep = 1;
  bool isCanceled = false;

  final Color bgTop = const Color(0xFFF6F1FF);
  final Color bgBottom = const Color(0xFFEDE7FF);
  final Color softCard = Colors.white.withOpacity(0.65);
  final Color primarySoft = const Color(0xFF9D8CFF);
  final Color textColor = const Color(0xFF4E3E8C);

  void _showInvoiceSheet(Map order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFFF6F1FF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// SHEET HANDLE
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              /// TITLE
              Text(
                "Invoice",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 15),

              /// INVOICE CARD
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 15),

                    Text(
                      order["title"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Artist: ${order["artist"]}",
                      style: TextStyle(color: textColor.withOpacity(0.7)),
                    ),

                    const SizedBox(height: 20),

                    _invoiceRow(
                      "Order Date",
                      "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                    ),

                    _invoiceRow("Artwork Price", order["price"]),
                    _invoiceRow("Platform Fee", "₹50"),
                    _invoiceRow("Taxes", "₹20"),

                    const Divider(height: 25),

                    _invoiceRow("Total", order["price"]),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// DOWNLOAD BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.download),
                  label: const Text(
                    "Download Invoice",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primarySoft,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Invoice downloaded successfully"),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _invoiceRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: textColor.withOpacity(0.7))),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.orderData;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [bgTop, bgBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios, color: textColor),
                      onPressed: () => Navigator.pop(context, order),
                    ),
                    const Spacer(),
                    Text(
                      "Order Details",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),

                const SizedBox(height: 20),

                /// PRODUCT CARD
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: softCard,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      /// PRODUCT INFO
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              order["image"],
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order["title"],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  order["artist"],
                                  style: TextStyle(
                                    color: textColor.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            order["price"],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// 🔥 FIXED PERFECT STEPPER
                      SizedBox(
                        height: 100,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            /// LINE
                            Positioned(
                              top: 22,
                              left: 60,
                              right: 60,
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      primarySoft,
                                      primarySoft.withOpacity(0.3),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),

                            /// STEPS
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _step("Order\nPlaced", 0),
                                _step("In\nProgress", 1),
                                _step("Review", 2),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    "Order Progress",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: softCard,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      _progressTile(
                        "Artist is working on your custom artwork.",
                        "1 minute ago",
                      ),
                      const SizedBox(height: 14),
                      _progressTile(
                        "Your order has been placed successfully.",
                        "2 hours ago",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// ACTION BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _actionButton(
                      "View Image",
                      Icons.remove_red_eye,
                      () => _showImage(order["image"]),
                    ),
                    _actionButton(
                      "Share",
                      Icons.share,
                      () => _shareOrder(order),
                    ),
                    _actionButton("Invoice", Icons.receipt_long, () {
                      _showInvoiceSheet(widget.orderData);
                    }),
                  ],
                ),

                const SizedBox(height: 30),

                /// MESSAGE & CANCEL
                Row(
                  children: [
                    Expanded(
                      child: _bigButton(
                        "Message",
                        const LinearGradient(
                          colors: [Color(0xFFB6A7FF), Color(0xFF9D8CFF)],
                        ),
                        _openMessageSheet,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _bigButton(
                        "Cancel Order",
                        const LinearGradient(
                          colors: [Color(0xFFFFB3C1), Color(0xFFFF6F91)],
                        ),
                        _cancelOrder,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// UPDATED STEP
  Widget _step(String text, int step) {
    bool active = currentStep >= step;

    return SizedBox(
      width: 90,
      child: Column(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? primarySoft : Colors.white,
              boxShadow: [
                BoxShadow(color: primarySoft.withOpacity(0.3), blurRadius: 8),
              ],
            ),
            child: Icon(
              Icons.check,
              color: active ? Colors.white : primarySoft,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: textColor),
          ),
        ],
      ),
    );
  }

  Widget _progressTile(String title, String time) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: primarySoft,
          child: const Icon(Icons.check, size: 14, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(title, style: TextStyle(color: textColor)),
        ),
        Text(
          time,
          style: TextStyle(color: textColor.withOpacity(0.6), fontSize: 12),
        ),
      ],
    );
  }

  Widget _actionButton(String text, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(text, style: TextStyle(color: textColor)),
          ],
        ),
      ),
    );
  }

  Widget _bigButton(String text, Gradient gradient, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _shareOrder(Map order) {
    Share.share(
      "Check out my artwork '${order["title"]}' by ${order["artist"]} for ${order["price"]}",
    );
  }

  void _cancelOrder() async {
    bool? confirm = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("Cancel Order"),
          content: const Text("Are you sure you want to cancel this order?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("No"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6F91),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      final user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance
          .collection("orders")
          .where("viewerId", isEqualTo: user!.uid)
          .where("artworkTitle", isEqualTo: widget.orderData["title"])
          .get()
          .then((snapshot) {
            for (var doc in snapshot.docs) {
              doc.reference.update({"status": "Canceled"});
            }
          });

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Order cancelled successfully")),
      );
    }
  }

  void _showImage(String imagePath) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(imagePath),
        ),
      ),
    );
  }

  /// UPDATED MESSAGE SHEET (WITH BORDER)
  void _openMessageSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            height: 220,
            child: Column(
              children: [
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Message the artist...",
                    filled: true,
                    fillColor: Colors.grey.withOpacity(0.1),

                    // 🔥 ADDED BORDER
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: primarySoft, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: primarySoft, width: 2),
                    ),
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primarySoft,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Send"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
