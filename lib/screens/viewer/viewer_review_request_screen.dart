import 'package:artiora/screens/viewer/viewer_profile_screen.dart';
import 'package:artiora/screens/viewer/viewer_request_submitted_screen.dart';
import 'package:flutter/material.dart';

class ViewerReviewRequestScreen extends StatelessWidget {
  const ViewerReviewRequestScreen({super.key});

  String _getImagePath(String label) {
    switch (label) {
      case 'Castle':
        return 'assets/images/landscapes/l.png';
      case 'Landscape':
        return 'assets/images/landscapes/L4.webp';
      case 'Abstract Style':
        return 'assets/images/abstract/a6.png';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOP BAR
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF8B7FD6),
                    ),
                  ),
                ],
              ),

              /// TITLE
              const Center(
                child: Text(
                  'Review Your Request',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6E63B6),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// IDEA CARD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 TOP PREVIEW IMAGE (Landscape from assets)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/images/landscapes/l7.png',
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          child: Text(
                            'A fantasy landscape painting of a majestic castle atop a mountain surrounded by a lush forest, with a serene lake reflecting the golden light of a sunset.',
                            style: TextStyle(
                              color: Color(0xFF6E63B6),
                              height: 1.4,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE7FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  'Edit',
                                  style: TextStyle(
                                    color: Color(0xFF8B7FD6),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Color(0xFF8B7FD6),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Wrap(
                      spacing: 8,
                      children: const [
                        _TagChip('Fantasy', bgColor: Color(0xFFEDE6FF)),
                        _TagChip('Surreal', bgColor: Color(0xFFE8F0FF)),
                        _TagChip('Realistic', bgColor: Color(0xFFEAF7F1)),
                        _TagChip('Impressionist', bgColor: Color(0xFFFFF1E6)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              /// EXAMPLE IMAGES
              const Text(
                'Example Images',
                style: TextStyle(
                  color: Color(0xFF6E63B6),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _ExampleImage(
                      label: 'Castle',
                      imagePath: _getImagePath('Castle'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ExampleImage(
                      label: 'Landscape',
                      imagePath: _getImagePath('Landscape'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ExampleImage(
                      label: 'Abstract Style',
                      imagePath: _getImagePath('Abstract Style'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Size: Medium\nAdd Elements: None',
                    style: TextStyle(color: Color(0xFF6E63B6)),
                  ),
                  Text(
                    'Budget:\n2,500 to 4,000 (INR)',
                    style: TextStyle(color: Color(0xFF6E63B6)),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),

              const SizedBox(height: 26),

              /// RECOMMENDED ARTISTS
              const Text(
                'Recommended Artists',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6E63B6),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundImage: NetworkImage(
                            "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Anna Roberts',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              Text(
                                'Landscape · 9,508 followers',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ViewerProfileScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B7FD6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'View Profile',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/images/landscapes/L4.webp',
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/images/digital/d4.png',
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ViewerRequestSubmittedScreen(),
                    ),
                  );
                },
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Submit Request',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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

/// ---------- COMPONENTS ----------

class _TagChip extends StatelessWidget {
  final String text;
  final Color bgColor;

  const _TagChip(this.text, {required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF6E63B6),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ExampleImage extends StatelessWidget {
  final String label;
  final String imagePath;

  const _ExampleImage({required this.label, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                width: double.infinity,
                color: Colors.black.withOpacity(0.4),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
