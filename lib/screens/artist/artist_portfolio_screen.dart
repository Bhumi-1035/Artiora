import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

enum PortfolioType { selling, collaboration, featured, creators }

class ArtistPortfolioScreen extends StatefulWidget {
  final PortfolioType type;
  final String title;

  const ArtistPortfolioScreen({
    super.key,
    required this.type,
    required this.title,
  });

  @override
  State<ArtistPortfolioScreen> createState() => _ArtistPortfolioScreenState();
}

class _ArtistPortfolioScreenState extends State<ArtistPortfolioScreen> {
  final List<File> _images = [];
  final picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() => _images.add(File(img.path)));
    }
  }

  /// ================= HEADER INFO BASED ON TYPE =================
  Map<String, String> get headerData {
    switch (widget.type) {
      case PortfolioType.selling:
        return {
          "subtitle": "Browse artworks available for purchase",
          "button": "Buy Artwork",
        };

      case PortfolioType.collaboration:
        return {
          "subtitle": "Open for creative collaborations",
          "button": "Collaborate",
        };

      case PortfolioType.featured:
        return {
          "subtitle": "Featured independent artist portfolio",
          "button": "View Profile",
        };

      case PortfolioType.creators:
        return {
          "subtitle": "Trending creator artworks",
          "button": "Follow Artist",
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = headerData;

    return Scaffold(
      backgroundColor: const Color(0xFFF2E9F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2E9F7),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF5E3E9F)),
        title: Text(
          widget.title,
          style: GoogleFonts.poppins(
            color: const Color(0xFF5E3E9F),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9C7EDB),
        onPressed: pickImage,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          /// ================= HEADER CARD =================
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF9C7EDB), Color(0xFFE6D9F8)],
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/images/artist/arts0.png'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        data["subtitle"]!,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(.9),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF5E3E9F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(data["button"]!),
                ),
              ],
            ),
          ),

          /// ================= GRID =================
          Expanded(
            child: _images.isEmpty
                ? Center(
                    child: Text(
                      "No artworks yet\nTap + to add",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(color: Colors.grey),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _images.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Image.file(
                                _images[index],
                                fit: BoxFit.cover,
                              ),
                            ),

                            /// TYPE BADGE
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(.6),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  widget.type.name.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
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
    );
  }
}
