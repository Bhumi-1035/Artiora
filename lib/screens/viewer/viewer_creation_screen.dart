import 'package:artiora/screens/viewer/viewer_describe_idea_screen.dart';
import 'package:flutter/material.dart';

class ViewerCreationScreen extends StatefulWidget {
  const ViewerCreationScreen({super.key});

  @override
  State<ViewerCreationScreen> createState() => _ViewerCreationScreenState();
}

class _ViewerCreationScreenState extends State<ViewerCreationScreen> {
  int? selectedIndex;

  final List<_CreationOption> _options = const [
    _CreationOption(
      icon: Icons.landscape,
      title: "Landscape",
      light: Color(0xFFEAF4F1),
      dark: Color(0xFFCADFD8),
    ),
    _CreationOption(
      icon: Icons.person,
      title: "Portrait",
      light: Color(0xFFF7E6F1),
      dark: Color(0xFFE3C1D8),
    ),
    _CreationOption(
      icon: Icons.brush,
      title: "Digital",
      light: Color(0xFFEAEAFF),
      dark: Color(0xFFCFCFFF),
    ),
    _CreationOption(
      icon: Icons.category,
      title: "Abstract",
      light: Color(0xFFFFEFE3),
      dark: Color(0xFFFFD9B8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4ECFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF7A6BB7)),
        title: const Text(
          "Create",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF7A6BB7),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            /// GRID
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _options.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: _CreationCard(
                      option: _options[index],
                      isSelected: selectedIndex == index,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 26),

            /// DESCRIBE BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: _GradientButton(
                text: "+ Describe Your Idea",
                onTap: selectedIndex == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ViewerDescribeIdeaScreen(),
                          ),
                        );
                      },
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Having Trouble Deciding?",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF7A6BB7),
              ),
            ),
            const SizedBox(height: 6),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 36),
              child: Text(
                "Let artists recommend ideas and styles for your approval.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Color(0xFF9B8FD0)),
              ),
            ),

            const SizedBox(height: 18),

            /// MATCH BUTTON (same size as describe)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: SizedBox(
                height: 48,
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF9C7BFF)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search, color: Color(0xFF9C7BFF)),
                      SizedBox(width: 8),
                      Text(
                        "Match with an artist",
                        style: TextStyle(
                          color: Color(0xFF9C7BFF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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

/* ------------------ MODEL ------------------ */

class _CreationOption {
  final IconData icon;
  final String title;
  final Color light;
  final Color dark;

  const _CreationOption({
    required this.icon,
    required this.title,
    required this.light,
    required this.dark,
  });
}

/* ------------------ CARD ------------------ */

class _CreationCard extends StatelessWidget {
  final _CreationOption option;
  final bool isSelected;

  const _CreationCard({required this.option, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [option.light, option.dark],
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: isSelected ? const Color(0xFF9C7BFF) : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(option.icon, size: 46, color: const Color(0xFF7A6BB7)),
          const SizedBox(height: 14),
          Text(
            option.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7A6BB7),
            ),
          ),
        ],
      ),
    );
  }
}

/* ------------------ BUTTON ------------------ */
class _GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _GradientButton({required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48, // EXACT SAME SIZE
      width: double.infinity,
      child: Material(
        color: Colors.transparent, // 🔥 removes base material
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          focusColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFA086E4), // same combo
                  Color(0xFF9C7BFF),
                ],
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
