import 'package:artiora/screens/viewer/viewer_review_request_screen.dart';
import 'package:flutter/material.dart';

class ViewerDescribeIdeaScreen extends StatefulWidget {
  const ViewerDescribeIdeaScreen({super.key});

  @override
  State<ViewerDescribeIdeaScreen> createState() =>
      _ViewerDescribeIdeaScreenState();
}

class _ViewerDescribeIdeaScreenState extends State<ViewerDescribeIdeaScreen>
    with TickerProviderStateMixin {
  late TextEditingController ideaController;

  String selectedStyle = 'Fantasy';
  String selectedSize = 'Medium';
  String selectedElement = 'None';

  final Set<String> selectedExamples = {};

  final Map<String, String> exampleIdeas = {
    'Castle':
        'Add a majestic castle with tall towers and warm sunset lighting.',
    'Landscape':
        'Include a cozy landscape near water surrounded by flowers and trees.',
    'Abstract Style':
        'Use abstract shapes, expressive brush strokes, and bold colors.',
  };

  final List<String> styles = [
    'Fantasy',
    'Surreal',
    'Realistic',
    'Impressionist',
    'Anime/Manga',
  ];

  @override
  void initState() {
    super.initState();
    ideaController = TextEditingController(
      text:
          'A fantasy landscape painting of a majestic castle atop a mountain surrounded by a lush forest, with a serene lake reflecting the golden light of a sunset.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Bar
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF8B7FD6),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Describe Your Idea',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8B7FD6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Hint
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Example: A cottage by the lake surrounded by flowers at sunset',
                  style: TextStyle(color: Color(0xFF9A8FD8)),
                ),
              ),

              const SizedBox(height: 16),

              /// Editable description
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  controller: ideaController,
                  maxLines: 5,
                  decoration: const InputDecoration(border: InputBorder.none),
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF6E63B6),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              /// Style chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: styles.map((style) {
                  final bool selected = selectedStyle == style;
                  return GestureDetector(
                    onTap: () => setState(() => selectedStyle = style),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF8B7FD6)
                            : Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        style,
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF8B7FD6),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              /// Size
              _DropdownTile(
                icon: Icons.brush,
                title: 'Size',
                value: selectedSize,
                onTap: () async {
                  final value = await _showStyledBottomSheet(
                    context,
                    'Select Size',
                    ['Small', 'Medium', 'Large'],
                  );
                  if (value != null) setState(() => selectedSize = value);
                },
              ),

              const SizedBox(height: 12),

              /// Add Elements
              _DropdownTile(
                icon: Icons.image_outlined,
                title: 'Add Elements',
                value: selectedElement,
                onTap: () async {
                  final value = await _showStyledBottomSheet(
                    context,
                    'Add Elements',
                    ['None', 'Castle', 'Forest', 'Lake', 'Characters'],
                  );
                  if (value != null) setState(() => selectedElement = value);
                },
              ),

              const SizedBox(height: 22),

              /// Example section
              const Text(
                'Example',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF8B7FD6),
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: exampleIdeas.keys.map((label) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _ExampleCard(
                        label: label,
                        selected: selectedExamples.contains(label),
                        onTap: () {
                          setState(() {
                            if (selectedExamples.contains(label)) {
                              selectedExamples.remove(label);
                            } else {
                              selectedExamples.add(label);
                              ideaController.text +=
                                  '\n\n${exampleIdeas[label]}';
                            }
                          });
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              /// Continue button (WORKING)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ViewerReviewRequestScreen(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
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

  Future<String?> _showStyledBottomSheet(
    BuildContext context,
    String title,
    List<String> options,
  ) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: const Color(0xFFF3ECFF),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8B7FD6),
              ),
            ),
            const SizedBox(height: 16),
            ...options.map(
              (e) => GestureDetector(
                onTap: () => Navigator.pop(context, e),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    e,
                    style: const TextStyle(
                      color: Color(0xFF6E63B6),
                      fontSize: 15,
                    ),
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

/// ---------- Components ----------

class _DropdownTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const _DropdownTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF8B7FD6)),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(color: Color(0xFF8B7FD6))),
            const Spacer(),
            Text(value, style: const TextStyle(color: Color(0xFF6E63B6))),
            const Icon(Icons.keyboard_arrow_down, color: Color(0xFF8B7FD6)),
          ],
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ExampleCard({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  String _getImagePath() {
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 130,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(16),
        border: selected
            ? Border.all(color: const Color(0xFF8B7FD6), width: 1.5)
            : null,
        boxShadow: selected
            ? [
                BoxShadow(
                  color: const Color(0xFF8B7FD6).withOpacity(0.6),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  _getImagePath(),
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                label,
                style: const TextStyle(color: Color(0xFF6E63B6)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ViewerDescribeIdeaScreenState extends State<ViewerDescribeIdeaScreen>
    with TickerProviderStateMixin {
  late TextEditingController ideaController;

  String selectedStyle = 'Fantasy';
  String selectedSize = 'Medium';
  String selectedElement = 'None';

  final Set<String> selectedExamples = {};

  /// 🔹 ARTIST SELECTION
  int? selectedArtistIndex;

  final List<_ArtistProfile> artists = const [
    _ArtistProfile(
      name: 'Aarav Mehta',
      role: 'Digital Illustrator',
      rating: 4.8,
    ),
    _ArtistProfile(name: 'Sanya Kapoor', role: 'Concept Artist', rating: 4.9),
    _ArtistProfile(name: 'Rohan Verma', role: 'Fantasy Painter', rating: 4.7),
    _ArtistProfile(name: 'Meera Iyer', role: 'Visual Storyteller', rating: 4.8),
  ];

  final Map<String, String> exampleIdeas = {
    'Castle':
        'Add a majestic castle with tall towers and warm sunset lighting.',
    'Cottage':
        'Include a cozy cottage near water surrounded by flowers and trees.',
    'Abstract Style':
        'Use abstract shapes, expressive brush strokes, and bold colors.',
  };

  final List<String> styles = [
    'Fantasy',
    'Surreal',
    'Realistic',
    'Impressionist',
    'Anime/Manga',
  ];

  @override
  void initState() {
    super.initState();
    ideaController = TextEditingController(
      text:
          'A fantasy landscape painting of a majestic castle atop a mountain surrounded by a lush forest, with a serene lake reflecting the golden light of a sunset.',
    );
  }

  @override
  Widget build(BuildContext context) {
    var container = Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFB89CFF), Color(0xFF8B7FD6)],
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      alignment: Alignment.center,
      child: const Text(
        'Continue',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 TOP BAR
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF8B7FD6),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Describe Your Idea',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8B7FD6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 HINT
              _softContainer(
                child: const Text(
                  'Example: A cottage by the lake surrounded by flowers at sunset',
                  style: TextStyle(color: Color(0xFF9A8FD8)),
                ),
              ),

              const SizedBox(height: 16),

              /// 🔹 DESCRIPTION
              _softContainer(
                child: TextField(
                  controller: ideaController,
                  maxLines: 5,
                  decoration: const InputDecoration(border: InputBorder.none),
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF6E63B6),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              /// 🔹 STYLE CHIPS
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: styles.map((style) {
                  final selected = selectedStyle == style;
                  return GestureDetector(
                    onTap: () => setState(() => selectedStyle = style),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF8B7FD6)
                            : Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        style,
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF8B7FD6),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 28),

              /// 🔹 FIND & CHOOSE ARTIST
              const Text(
                'Find & Choose an Artist',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8B7FD6),
                ),
              ),

              const SizedBox(height: 16),

              Column(
                children: List.generate(artists.length, (index) {
                  final artist = artists[index];
                  final selected = selectedArtistIndex == index;

                  return GestureDetector(
                    onTap: () => setState(() => selectedArtistIndex = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(18),
                        border: selected
                            ? Border.all(
                                color: const Color(0xFF8B7FD6),
                                width: 1.6,
                              )
                            : null,
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFF8B7FD6,
                                  ).withOpacity(0.6),
                                  blurRadius: 18,
                                  spreadRadius: 2,
                                ),
                              ]
                            : [],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: const Color(0xFFE7DEFF),
                            child: const Icon(
                              Icons.person,
                              color: Color(0xFF8B7FD6),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                artist.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF6E63B6),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                artist.role,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF9A8FD8),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            '⭐ ${artist.rating}',
                            style: const TextStyle(color: Color(0xFF8B7FD6)),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 26),

              /// 🔹 CONTINUE BUTTON
              GestureDetector(
                onTap: selectedArtistIndex == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ViewerReviewRequestScreen(),
                          ),
                        );
                      },
                child: container,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _softContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

/// ---------- MODEL ----------
class _ArtistProfile {
  final String name;
  final String role;
  final double rating;

  const _ArtistProfile({
    required this.name,
    required this.role,
    required this.rating,
  });
}
