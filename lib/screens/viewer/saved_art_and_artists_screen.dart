import 'package:flutter/material.dart';

class SavedArtAndArtistsScreen extends StatefulWidget {
  const SavedArtAndArtistsScreen({super.key});

  @override
  State<SavedArtAndArtistsScreen> createState() =>
      _SavedArtAndArtistsScreenState();
}

class _SavedArtAndArtistsScreenState extends State<SavedArtAndArtistsScreen> {
  int topTabIndex = 0; // 0 = artworks, 1 = artists

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF4B3F72)),
        centerTitle: true,
        title: const Text(
          "ARTiORA",
          style: TextStyle(
            color: Color(0xFF4B3F72),
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        actions: const [Padding(padding: EdgeInsets.only(right: 16))],
      ),
      body: Column(
        children: [
          _searchBar(),
          const SizedBox(height: 14),
          _topTabs(),
          const SizedBox(height: 16),

          /// GRID
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: 6,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  return topTabIndex == 0
                      ? _ArtworkCard(showFollow: index.isEven)
                      : _ArtistCard(showFollow: index.isOdd);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= SEARCH =================
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Row(
          children: [
            Icon(Icons.search, color: Color(0xFF9A94B8)),
            SizedBox(width: 10),
            Text(
              "Search your favorites",
              style: TextStyle(color: Color(0xFF9A94B8)),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= TOP TABS =================
  Widget _topTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _tabButton("Saved Artworks", topTabIndex == 0, () {
          setState(() => topTabIndex = 0);
        }),
        const SizedBox(width: 12),
        _tabButton("Saved Artists", topTabIndex == 1, () {
          setState(() => topTabIndex = 1);
        }),
      ],
    );
  }

  Widget _tabButton(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFB38CFF) : Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.white : const Color(0xFF4B3F72),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// ================= ARTWORK CARD =================
class _ArtworkCard extends StatelessWidget {
  final bool showFollow;

  const _ArtworkCard({required this.showFollow});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xFFE7E1FF),
            ),
          ),
          const Positioned(
            top: 10,
            right: 10,
            child: Icon(Icons.bookmark, color: Colors.white),
          ),
          Positioned(
            bottom: 12,
            left: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Artwork Name",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (showFollow)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      "Follow",
                      style: TextStyle(color: Colors.white, fontSize: 12),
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

/// ================= ARTIST CARD =================
class _ArtistCard extends StatelessWidget {
  final bool showFollow;

  const _ArtistCard({required this.showFollow});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                color: const Color(0xFFE7E1FF),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                const Text(
                  "Artist Name",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4B3F72),
                  ),
                ),
                if (showFollow)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB38CFF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      "Following",
                      style: TextStyle(color: Colors.white, fontSize: 12),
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
