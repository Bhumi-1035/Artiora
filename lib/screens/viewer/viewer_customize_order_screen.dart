import 'package:flutter/material.dart';

class ViewerCustomizeOrderScreen extends StatefulWidget {
  final Map<String, dynamic> item;
  final Function(Map<String, dynamic>) onSave;

  const ViewerCustomizeOrderScreen({
    super.key,
    required this.item,
    required this.onSave,
  });

  @override
  State<ViewerCustomizeOrderScreen> createState() =>
      _ViewerCustomizeOrderScreenState();
}

class _ViewerCustomizeOrderScreenState
    extends State<ViewerCustomizeOrderScreen> {
  final TextEditingController descriptionController = TextEditingController();

  String selectedStyle = "Sketch";
  String selectedSize = "Square";
  String selectedFormat = "Digital";
  String selectedBackground = "Light Lavender";

  bool allowSuggestions = true;
  bool requireApproval = false;

  double basePrice = 80;
  double total = 80;

  @override
  void initState() {
    super.initState();
    calculateTotal();
  }

  void calculateTotal() {
    total = basePrice;
    setState(() {});
  }

  Widget buildOptionBox(
    String text,
    String selectedValue,
    Function(String) onTap,
  ) {
    bool isSelected = text == selectedValue;

    return GestureDetector(
      onTap: () => onTap(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF9C7BFF)
                : const Color(0xFFD8CFFF),
            width: 1.2,
          ),
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFFD1C4FF), Color(0xFF9C7BFF)],
                )
              : null,
          color: isSelected ? null : const Color(0xFFF8F4FF),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF6F5B95),
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget buildSection(
    String title,
    List<String> options,
    String selected,
    Function(String) onTap,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF6F5B95),
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: options
              .map((e) => buildOptionBox(e, selected, onTap))
              .toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF6F5B95)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Customize Your Order",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6F5B95),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// DESCRIPTION
                      const Text(
                        "Description / Instructions",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6F5B95),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: descriptionController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: "Tell the artist exactly what you want",
                          filled: true,
                          fillColor: const Color(0xFFF8F4FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFFD8CFFF),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// STYLE
                      buildSection(
                        "Style Preferences",
                        ["Sketch", "Realistic", "Minimal", "Watercolor"],
                        selectedStyle,
                        (val) {
                          setState(() => selectedStyle = val);
                        },
                      ),

                      const SizedBox(height: 20),

                      /// SIZE
                      buildSection(
                        "Size / Format",
                        ["Square", "Portrait", "Print-Ready"],
                        selectedSize,
                        (val) {
                          setState(() => selectedSize = val);
                        },
                      ),

                      const SizedBox(height: 20),

                      /// FINAL FORMAT
                      buildSection(
                        "Final Format",
                        ["Digital", "Canvas", "Framed", "Poster"],
                        selectedFormat,
                        (val) {
                          setState(() => selectedFormat = val);
                        },
                      ),

                      const SizedBox(height: 20),

                      /// BACKGROUND COLOR
                      buildSection(
                        "Background Preference",
                        ["White", "Lavender", "Light Lavender", "Soft Beige"],
                        selectedBackground,
                        (val) {
                          setState(() => selectedBackground = val);
                        },
                      ),

                      const SizedBox(height: 25),

                      /// BUDGET
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Budget",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "\$${total.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF6F5B95),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// TOGGLES (UNCHANGED)
                      SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        value: allowSuggestions,
                        activeThumbColor: const Color(0xFF9C7BFF),
                        title: const Text("Allow artist suggestions"),
                        onChanged: (val) {
                          setState(() {
                            allowSuggestions = val;
                          });
                        },
                      ),

                      SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        value: requireApproval,
                        activeThumbColor: const Color(0xFF9C7BFF),
                        title: const Text("Require approval before delivery"),
                        onChanged: (val) {
                          setState(() {
                            requireApproval = val;
                          });
                        },
                      ),

                      const SizedBox(height: 30),

                      /// SAVE
                      GestureDetector(
                        onTap: () {
                          widget.onSave({"finalPrice": total});

                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFD1C4FF), Color(0xFF9C7BFF)],
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "Save Customization",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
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
