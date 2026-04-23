import 'package:artiora/screens/artist/artist_exhibition_register_screen.dart';
import 'package:artiora/screens/artist/artist_portfolio_screen.dart';
import 'package:artiora/screens/artist/artist_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ArtistConnectScreen extends StatelessWidget {
  const ArtistConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 COMMUNITY CONNECTIONS HEADER (CENTERED + INNOVATIVE)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF9C7EDB), Color(0xFFE6D9F8)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Decorative divider (subtle innovation)
                  Container(
                    width: 48,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  Text(
                    "COMMUNITY CONNECTIONS",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "Participate in exhibitions and connect with fellow artists for collaboration and networking.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        height: 1.6,
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 UPCOMING EXHIBITIONS (SAME AS HOME SCREEN – OFFLINE)
            _sectionTitle("Artiora Art Exhibitions"),
            _upcomingExhibitions(),

            const SizedBox(height: 30),

            /// 🔹 ARTIST COLLECTIONS (OFFLINE – DIFFERENT IMAGE EACH)
            _sectionTitle("Artists Collections"),
            _artistCollections(),

            const SizedBox(height: 30),

            /// 🔹 CONNECT WITH ARTISTS (UNCHANGED)
            _sectionTitle("Connect with Artists"),
            _connectWithArtists(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ================= UPCOMING EXHIBITIONS =================
  Widget _upcomingExhibitions() {
    final List<String> exhibitionImages = [
      'assets/images/exhibition/exh.png',
      'assets/images/exhibition/exh2.png',
    ];

    final PageController controller = PageController(viewportFraction: 0.88);

    return SizedBox(
      height: 170,
      child: PageView.builder(
        controller: controller,
        itemCount: exhibitionImages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                children: [
                  Image.asset(
                    exhibitionImages[index],
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8E6CD8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ExhibitionRegisterScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Register",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ================= ARTIST COLLECTIONS =================
  Widget _artistCollections() {
    final List<String> artImages = [
      'assets/images/artist/arts0.png',
      'assets/images/artist/arts1.png',
      'assets/images/artist/arts2.png',
      'assets/images/artist/arts3.png',
    ];

    final List<String> artistNames = [
      'Sophie Renard',
      'Ava Hayes',
      'Deepa Patel',
      'Aaron Park',
    ];

    final List<String> prices = ['\$150', '\$180', '\$130', '\$200'];

    final List<String> artistCardTitles = [
      "Artists Selling Their Work",
      "Artists Looking for Collaboration",
      "Featured Independent Artists",
      "Trending Art Creators",
      "New & Emerging Artists",
    ];

    return SizedBox(
      height: 310,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: artImages.length,
        itemBuilder: (context, index) {
          return Container(
            width: 220,
            margin: const EdgeInsets.only(left: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.white.withOpacity(0.92),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// IMAGE
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(22),
                  ),
                  child: Image.asset(
                    artImages[index],
                    height: 135,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                /// TITLE INSIDE CARD (THIS IS WHAT YOU ASKED)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
                  child: Text(
                    artistCardTitles[index % artistCardTitles.length],
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF5E3E9F),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// ARTIST NAME + PRICE
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: const Color(0xFF9C7EDB),
                        child: Text(
                          artistNames[index][0],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          artistNames[index],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        prices[index],
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5E3E9F),
                        ),
                      ),
                    ],
                  ),
                ),

                /// BUTTON
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        PortfolioType type;

                        switch (index) {
                          case 0:
                            type = PortfolioType.selling;
                            break;
                          case 1:
                            type = PortfolioType.collaboration;
                            break;
                          case 2:
                            type = PortfolioType.featured;
                            break;
                          default:
                            type = PortfolioType.creators;
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ArtistPortfolioScreen(
                              type: type,
                              title: artistCardTitles[index],
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C7EDB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        "Art Portfolio",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ================= CONNECT WITH ARTISTS =================
  Widget _connectWithArtists() {
    final List<String> artistImages = [
      "https://images.unsplash.com/photo-1544005313-94ddf0286df2",
      "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde",
      "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
      "https://images.unsplash.com/photo-1527980965255-d3b416303d12",
      "https://images.unsplash.com/photo-1517841905240-472988babdf9",
      "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
    ];

    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(left: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              border: Border.all(
                color: const Color(0xFF9B76FF).withOpacity(0.35),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9B76FF).withOpacity(0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: NetworkImage(
                    "${artistImages[index]}?w=200&h=200&fit=crop",
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Artist ${index + 1}",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ArtistProfileScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8E6CD8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Connect",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF5E3E9F),
        ),
      ),
    );
  }
}
