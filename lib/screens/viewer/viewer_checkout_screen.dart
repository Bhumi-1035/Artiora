import 'package:artiora/screens/viewer/viewer_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewerCheckoutScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const ViewerCheckoutScreen({super.key, required this.cartItems});

  @override
  State<ViewerCheckoutScreen> createState() => _ViewerCheckoutScreenState();
}

bool showUpiScanner = false;
bool isProcessing = false;

class _ViewerCheckoutScreenState extends State<ViewerCheckoutScreen> {
  bool billingExpanded = false;
  bool deliveryExpanded = false;
  bool paymentExpanded = false;

  String selectedDelivery = "Standard";
  String selectedPayment = "Card";

  double deliveryFee = 0;

  String address =
      "221B Baker Street, Apt 3C\nSpringfield, IL 62704\nUnited States";

  Future<void> placeOrderToFirestore() async {
    final user = FirebaseAuth.instance.currentUser;

    /// 🔹 GET VIEWER NAME FROM USERS COLLECTION
    final userDoc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .get();

    final viewerName = userDoc.data()?["name"] ?? "Viewer";

    for (var item in widget.cartItems) {
      await FirebaseFirestore.instance.collection("orders").add({
        "artworkTitle": item["title"],
        "image": item["image"],
        "price": item["price"],

        "artistName": item["artist"],
        "artistId": item["artistId"],

        "viewerId": user.uid,
        "viewerName": viewerName, // ✅ name instead of email

        "status": "pending",
        "createdAt": FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> startPaymentFlow() async {
    _showProcessingDialog();

    await Future.delayed(const Duration(seconds: 2));

    Navigator.pop(context); // close processing

    _showSuccessDialog();
  }

  void _showProcessingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              CircularProgressIndicator(color: Color(0xFF6A5AE0)),
              SizedBox(height: 20),
              Text(
                "Processing Payment...",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 7, 5, 19),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 35,
                backgroundColor: Colors.green,
                child: Icon(Icons.check, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Payment Successful!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 2, 2, 3),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your customized artwork is now being processed.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A5AE0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                ),
                onPressed: () async {
                  await FirebaseFirestore.instance.collection("orders").add({
                    "artworkTitle": "Custom Artwork",
                    "viewerName": "Viewer User",
                    "image": "assets/images/digital/d6.webp",
                    "status": "pending",
                    "artistId": "artist123",
                    "timestamp": FieldValue.serverTimestamp(),
                  });

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ViewerHomeScreen(initialIndex: 3),
                    ),
                    (route) => false,
                  );
                },

                child: const Text(
                  "Done",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= CALCULATIONS =================
  double get subtotal =>
      widget.cartItems.fold(0.0, (s, i) => s + ((i["price"] ?? 0).toDouble()));

  double get customizationTotal => widget.cartItems.fold(0.0, (s, i) {
    final price = (i["price"] ?? 0).toDouble();
    final finalPrice = (i["finalPrice"] ?? price).toDouble();
    return s + (finalPrice - price);
  });

  double get updatedTotal => subtotal + customizationTotal + deliveryFee;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EEFF),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            /// ================= CONTENT =================
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: [
                  _buildDropdownSection(
                    "Billing Address",
                    billingExpanded,
                    () => setState(() => billingExpanded = !billingExpanded),
                    _billingContent(),
                  ),
                  const SizedBox(height: 14),

                  _buildDropdownSection(
                    "Delivery Options",
                    deliveryExpanded,
                    () => setState(() => deliveryExpanded = !deliveryExpanded),
                    _deliveryContent(),
                  ),
                  const SizedBox(height: 14),

                  _buildDropdownSection(
                    "Payment Method",
                    paymentExpanded,
                    () => setState(() => paymentExpanded = !paymentExpanded),
                    _paymentContent(),
                  ),
                  const SizedBox(height: 22),

                  const Text(
                    "Your Order",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6A5AE0),
                    ),
                  ),
                  const SizedBox(height: 14),

                  ...widget.cartItems.map(_buildOrderItem),

                  const SizedBox(height: 12),

                  _buildTotalRow("Order Total", subtotal),
                  _buildTotalRow("Customization Fee", customizationTotal),
                  _buildTotalRow("Delivery Fee", deliveryFee),
                  const Divider(),
                  _buildTotalRow("Updated Total", updatedTotal, isBold: true),

                  const SizedBox(height: 10), // SMALL controlled space only
                ],
              ),
            ),

            /// ================= PLACE ORDER =================
            _buildPlaceOrderButton(),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF6A5AE0)),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          const Text(
            "Checkout",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6A5AE0),
            ),
          ),
        ],
      ),
    );
  }

  // ================= DROPDOWN =================

  Widget _buildDropdownSection(
    String title,
    bool expanded,
    VoidCallback onTap,
    Widget child,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            trailing: Icon(
              expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: const Color(0xFF6A5AE0),
            ),
            onTap: onTap,
          ),
          if (expanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: const BoxDecoration(
                color: Color(0xFFEDE7FF),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(18),
                ),
              ),
              child: child,
            ),
        ],
      ),
    );
  }

  // ================= BILLING =================

  Widget _billingContent() {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Colors.green),
        const SizedBox(width: 10),
        Expanded(child: Text(address, style: const TextStyle(fontSize: 14))),
        GestureDetector(
          onTap: () async {
            TextEditingController controller = TextEditingController(
              text: address,
            );

            await showDialog(
              context: context,
              builder: (_) {
                return AlertDialog(
                  title: const Text("Edit Address"),
                  content: TextField(controller: controller, maxLines: 3),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          address = controller.text;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text("Save"),
                    ),
                  ],
                );
              },
            );
          },
          child: const Icon(Icons.edit, color: Colors.deepPurple),
        ),
      ],
    );
  }

  // ================= DELIVERY =================

  Widget _deliveryContent() {
    return Column(
      children: [
        _deliveryOption("Standard", 0),
        _deliveryOption("Express", 20),
        _deliveryOption("Rush", 40),
      ],
    );
  }

  Widget _deliveryOption(String title, int price) {
    bool selected = selectedDelivery == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDelivery = title;
          deliveryFee = price.toDouble();
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEDE7FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF6A5AE0) : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? Colors.green : Colors.grey,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "$title ${price == 0 ? "(Free)" : "+ \$$price"}",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= PAYMENT =================

  Widget _paymentContent() {
    return Column(
      children: [
        _paymentOption("Card", Icons.credit_card),
        _paymentOption("UPI", Icons.qr_code),
        if (selectedPayment == "UPI" && showUpiScanner) _upiScannerSection(),
        _paymentOption("Cash", Icons.money),
      ],
    );
  }

  Widget _paymentOption(String type, IconData icon) {
    bool selected = selectedPayment == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = type;
          showUpiScanner = type == "UPI";
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEDE7FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF6A5AE0) : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? const Color(0xFF6A5AE0) : Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                type,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            if (selected) const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _upiScannerSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECFF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color.fromARGB(255, 1, 1, 2)),
      ),
      child: Column(
        children: [
          const Text(
            "Scan QR to Pay",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF6A5AE0),
            ),
          ),
          const SizedBox(height: 11),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.qr_code_2_rounded,
              size: 150,
              color: Color.fromARGB(255, 9, 8, 12),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Amount: Auto-filled",
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ================= ORDER ITEM =================

  Widget _buildOrderItem(Map<String, dynamic> item) {
    final price = (item["price"] ?? 0).toDouble();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item["image"],
              width: 65,
              height: 65,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item["name"] ?? "",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            "\$${price.toStringAsFixed(2)}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ================= TOTAL =================

  Widget _buildTotalRow(String title, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            "\$${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ================= BUTTON =================
  Widget _buildPlaceOrderButton() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(35),
            gradient: const LinearGradient(
              colors: [Color(0xFFD1C4FF), Color(0xFF9C7BFF)],
            ),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
            ),
            onPressed: () async {
              _showProcessingDialog();

              await placeOrderToFirestore(); // ⭐ SAVE ORDER TO FIRESTORE

              await Future.delayed(const Duration(seconds: 2));

              Navigator.pop(context);

              _showSuccessDialog();
            },
            child: const Text(
              "Place Order",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
