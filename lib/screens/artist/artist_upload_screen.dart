import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ArtistUploadScreen extends StatefulWidget {
  const ArtistUploadScreen({super.key});

  @override
  State<ArtistUploadScreen> createState() => _ArtistUploadScreenState();
}

class _ArtistUploadScreenState extends State<ArtistUploadScreen> {
  final ImagePicker _picker = ImagePicker();

  File? selectedImage;
  String? selectedCategory;

  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  final List<String> categories = [
    "Portrait",
    "Illustration",
    "Painting",
    "Digital Art",
    "Abstract",
    "Photography",
  ];

  final bgGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF6F1FF), Color(0xFFEDE2FF), Color(0xFFF9F5FF)],
  );

  final buttonGradient = const LinearGradient(
    colors: [Color(0xFFB28CF6), Color(0xFF2E145C)],
  );

  // ================= IMAGE PICK =================

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  // ================= CATEGORY SHEET =================

  void showCategorySheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFFF3ECFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Select Category",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: categories.map((cat) {
                  final selected = selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedCategory = cat);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        gradient: selected ? buttonGradient : null,
                        color: selected ? null : Colors.white,
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 25),
            ],
          ),
        );
      },
    );
  }

  // ================= PUBLISH FLOW (UPDATED) =================

  void handlePublish() {
    if (selectedImage == null ||
        titleController.text.isEmpty ||
        selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all required fields")),
      );
      return;
    }

    showUploadSheet();
  }

  // ================= DIRECT UPLOAD SHEET =================

  void showUploadSheet() {
    int progress = 0;
    bool completed = false;

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            Timer.periodic(const Duration(milliseconds: 15), (timer) {
              if (progress >= 100) {
                timer.cancel();
                setState(() => completed = true);
              } else {
                setState(() => progress++);
              }
            });

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFF4ECFF),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: completed
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 70,
                          color: Colors.green,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Your artwork is ready 🎉",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 25),
                        _gradientButton("Done", () {
                          Navigator.pop(context);
                        }),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Publishing Artwork...",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 20),
                        LinearProgressIndicator(
                          value: progress / 100,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(20),
                          backgroundColor: Colors.white,
                          valueColor: const AlwaysStoppedAnimation(
                            Color(0xFFB28CF6),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text("$progress%"),
                        const SizedBox(height: 20),
                      ],
                    ),
            );
          },
        );
      },
    );
  }

  // ================= MAIN UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: bgGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    pickImage();
                  },
                  child: Container(
                    height: 230,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: const Color(
                        0xFFEDE4FF,
                      ), // soft lavender background
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF9F7BFF).withOpacity(0.25),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: selectedImage != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.add,
                                  size: 32,
                                  color: Color(0xFF8E6DF7),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Upload Image",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF6A5ACD),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                _field("Artwork Title", titleController),
                const SizedBox(height: 15),
                _field(
                  "₹ Price",
                  priceController,
                  keyboard: TextInputType.number,
                ),
                const SizedBox(height: 15),
                _field("Description", descriptionController, maxLines: 3),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: showCategorySheet,
                  child: _infoCard(
                    "Category",
                    selectedCategory ?? "Select Category",
                  ),
                ),
                const SizedBox(height: 30),
                _gradientButton("Publish Artwork", handlePublish),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= SMALL COMPONENTS =================

  Widget _field(
    String hint,
    TextEditingController controller, {
    TextInputType? keyboard,
    int maxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        decoration: InputDecoration(border: InputBorder.none, hintText: hint),
      ),
    );
  }

  Widget _infoCard(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.75),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _gradientButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: buttonGradient,
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
