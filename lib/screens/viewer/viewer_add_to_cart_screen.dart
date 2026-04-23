import 'package:artiora/screens/viewer/viewer_checkout_screen.dart';
import 'package:artiora/screens/viewer/viewer_customize_order_screen.dart';
import 'package:flutter/material.dart';
import 'package:artiora/screens/viewer/viewer_home_screen.dart';
import 'package:share_plus/share_plus.dart';

class ViewerAddToCartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const ViewerAddToCartScreen({super.key, required this.cartItems});

  @override
  State<ViewerAddToCartScreen> createState() => _ViewerAddToCartScreenState();
}

class _ViewerAddToCartScreenState extends State<ViewerAddToCartScreen> {
  final List<Map<String, dynamic>> moreArt = [
    {
      "title": "Expressive Artwork",
      "price": 3499,
      "image": "assets/images/portraits/s5.png",
    },
    {
      "title": "Mystic Dreamer",
      "price": 4999,
      "image": "assets/images/digital/d6.webp",
    },
    {
      "title": "Vibrant Sunset",
      "price": 5999,
      "image": "assets/images/landscapes/L4.webp",
    },
    {
      "title": "Serene Waters",
      "price": 3999,
      "image": "assets/images/portraits/P0.png",
    },
  ];

  void proceedToCheckout() {
    if (widget.cartItems.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Your cart is empty")));
      return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
            ViewerCheckoutScreen(cartItems: widget.cartItems),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
      ),
    );
  }

  double getTotal() {
    double total = 0;
    for (var item in widget.cartItems) {
      total += item['finalPrice'] ?? item['price'];
    }
    return total;
  }

  void showCustomizeSheet(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ViewerCustomizeOrderScreen(
        item: item,
        onSave: (customData) {
          setState(() {
            item['finalPrice'] = customData['finalPrice'];
          });
        },
      ),
    );
  }

  void handleMenuAction(String value, Map item) {
    if (value == "save") {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Saved for later")));
    } else if (value == "share") {
      Share.share(
        "Check out this artwork: ${item['title']} for ₹${item['price']}",
      );
    } else if (value == "delete") {
      setState(() {
        widget.cartItems.remove(item);
      });
    }
  }

  void addToCart(Map<String, dynamic> artwork) {
    setState(() {
      widget.cartItems.add({
        "title": artwork["title"],
        "image": artwork["image"],
        "price": artwork["price"],
        "artist": artwork["artistName"],
        "artistId": artwork["artistId"],
      });
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("${artwork['title']} added")));
  }

  void proceedtocheckout() {
    if (widget.cartItems.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Your collection is empty")));
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Proceeding to Checkout")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4EDFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF6F5B95)),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const ViewerHomeScreen()),
              (route) => false,
            );
          },
        ),
        title: const Text(
          "My Collection",
          style: TextStyle(
            color: Color(0xFF6F5B95),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                /// ================= CART ITEMS =================
                ...widget.cartItems.map((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            item['image'],
                            width: 95,
                            height: 95,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// TITLE + MENU
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item['title'],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF3D3959),
                                      ),
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    icon: const Icon(
                                      Icons.more_vert,
                                      color: Color(0xFF6F5B95),
                                    ),
                                    onSelected: (value) =>
                                        handleMenuAction(value, item),
                                    itemBuilder: (context) => const [
                                      PopupMenuItem(
                                        value: "save",
                                        child: Text("Save for later"),
                                      ),
                                      PopupMenuItem(
                                        value: "share",
                                        child: Text("Share"),
                                      ),
                                      PopupMenuItem(
                                        value: "delete",
                                        child: Text(
                                          "Delete",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 4),

                              /// PRICE
                              Text(
                                "₹ ${item['price']}.00",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromARGB(255, 5, 5, 6),
                                ),
                              ),

                              const SizedBox(height: 8),

                              if (item['delivery'] != null &&
                                  item['delivery'] != "Standard (Free)")
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      item['delivery'],
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF6F5B95),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Switch(
                                      value:
                                          item['delivery'] == "Rush +\$20.00",
                                      activeThumbColor: const Color(0xFF9C7BFF),
                                      onChanged: (val) {
                                        setState(() {
                                          if (val) {
                                            item['delivery'] = "Rush +\$20.00";
                                            item['deliveryPrice'] = 20;
                                          } else {
                                            item['delivery'] =
                                                "Express +\$10.00";
                                            item['deliveryPrice'] = 10;
                                          }

                                          item['finalPrice'] =
                                              item['price'] +
                                              item['deliveryPrice'];
                                        });
                                      },
                                    ),
                                  ],
                                ),

                              /// SMALL CUSTOMIZE BUTTON
                              GestureDetector(
                                onTap: () => showCustomizeSheet(item),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color.fromARGB(
                                          255,
                                          228,
                                          217,
                                          229,
                                        ), // Light pastel pink
                                        Color.fromARGB(
                                          255,
                                          197,
                                          52,
                                          16,
                                        ), // Soft lavender pink
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: const Text(
                                    "Customize",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 10),

                /// ================= MORE ART =================
                const Text(
                  "More Art You'll Love",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D3959),
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: moreArt.length,
                    itemBuilder: (context, index) {
                      final art = moreArt[index];

                      return Container(
                        width: 170,
                        margin: const EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: const Color(0xFF9C7BFF), // Border color
                            width: 1.5, // Border thickness
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(22),
                              ),
                              child: Image.asset(
                                art['image'],
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    art['title'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "₹ ${art['price']}",
                                    style: const TextStyle(
                                      color: Color(0xFF7B4DFF),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  GestureDetector(
                                    onTap: () => addToCart(art),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color.fromARGB(255, 125, 97, 226),
                                            Color.fromARGB(255, 30, 15, 76),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          "Add",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          /// ================= TOTAL + CHECKOUT =================
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "₹ ${getTotal().toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 111, 91, 149),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFD1C4FF), Color(0xFF9C7BFF)],
                      ),
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: proceedToCheckout,
                      child: const Text(
                        "Proceed to Checkout",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
