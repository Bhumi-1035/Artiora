import 'package:artiora/screens/artist/add_artwork_screen.dart';
import 'package:artiora/screens/artist/artist_edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ArtistProfileScreen extends StatefulWidget {
  const ArtistProfileScreen({super.key});

  @override
  State<ArtistProfileScreen> createState() => _ArtistProfileScreenState();
}

File? profileImage;
File? selectedImage;
final ImagePicker picker = ImagePicker();

class _ArtistProfileScreenState extends State<ArtistProfileScreen>
    with SingleTickerProviderStateMixin {
  String name = "Lisa Artman";
  String username = "@LisaArt";
  String bio =
      "Landscape artist • Dreamer with a paintbrush\nCapturing the beauty of nature, one canvas at a time 🎨🍃";

  Color profileColor = Colors.white;

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  int posts = 3;
  int followers = 324;
  int following = 10;

  bool isFollowing = false;

  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  void _openEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          name: name,
          username: username,
          bio: bio,
          profileColor: profileColor,
          profileImage: profileImage,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        name = result["name"];
        username = result["username"];
        bio = result["bio"];
        profileImage = result["profileImage"];
      });
    }
  }

  /// FOLLOW BUTTON → OPENS SCREEN
  void _toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
      isFollowing ? followers++ : followers--;
    });
  }

  void _openMessage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MessagesScreen()),
    );
  }

  String _formatFollowers(int value) {
    if (value >= 100) {
      return "${(value / 1000).toStringAsFixed(1)}k";
    }
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FF),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 80),

                  /// PROFILE ROW
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: profileColor,
                        backgroundImage: profileImage != null
                            ? FileImage(profileImage!)
                            : null,
                        child: profileImage == null
                            ? const Icon(Icons.person, color: Colors.white)
                            : null,
                      ),
                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2E2A47),
                              ),
                            ),
                            const SizedBox(height: 6),

                            Row(
                              children: [
                                Text(
                                  username,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF7B7697),
                                  ),
                                ),
                                const Spacer(),

                                /// UPDATED EDIT PROFILE BUTTON
                                GestureDetector(
                                  onTap: _openEditProfile,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFE9E2FF),
                                          Color(0xFFD8CEF8),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: const Text(
                                      "Edit Profile",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF7B7697),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// STATS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat(posts.toString(), "Posts"),
                      _buildStat(_formatFollowers(followers), "Followers"),
                      _buildStat(following.toString(), "Following"),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Text(
                    bio,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF7B7697),
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// FOLLOW & MESSAGE BUTTONS (UPDATED)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: _toggleFollow,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color.fromARGB(255, 224, 213, 246),
                                  Color.fromARGB(255, 161, 129, 243),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isFollowing ? "Following" : "Follow",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: GestureDetector(
                          onTap: _openMessage,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFE9E2FF), Color(0xFFD9D0F6)],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.chat_bubble,
                                  size: 18,
                                  color: Color(0xFF7B7697),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "Message",
                                  style: TextStyle(
                                    color: Color(0xFF7B7697),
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

                  const SizedBox(height: 30),

                  /// TOP ARTWORK
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Top Artwork",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2E2A47),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    children: [
                      AnimatedBuilder(
                        animation: _glowController,
                        builder: (context, child) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AddArtworkScreen(),
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  colors: [
                                    Color.lerp(
                                      const Color(0xFF9B76FF),
                                      const Color(0xFFBFA6FF),
                                      _glowController.value,
                                    )!,
                                    const Color(0xFFE8E2FF),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF9B76FF,
                                    ).withOpacity(0.4),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.add,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const ArtworkCard(
                        imagePath: "assets/images/portraits/s4.png",
                        title: "Expressive",
                        tag: "Timeless Beauty",
                      ),
                      const ArtworkCard(
                        imagePath: "assets/images/landscapes/l1.jpg",
                        title: "Forest Whisper",
                        tag: "Oil Paint",
                      ),
                      const ArtworkCard(
                        imagePath: "assets/images/digital/d3.png",
                        title: "Neon Mind",
                        tag: "Acrylic",
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),

            /// BACK BUTTON
            Positioned(
              top: 10,
              left: 6,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Color(0xFF2E2A47),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Color(0xFF7B7697))),
      ],
    );
  }
}

class ArtworkCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String tag;

  const ArtworkCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: 8,
          left: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF9B76FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> chats = [
      {
        "name": "Emily Parker",
        "message": "Thank you for the artwork!",
        "time": "2m",
        "image": "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
      },
      {
        "name": "Daniel Kim",
        "message": "Can you send progress update?",
        "time": "10m",
        "image": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
      },
      {
        "name": "Sophia Lee",
        "message": "This looks amazing already!",
        "time": "1h",
        "image": null,
      },
      {
        "name": "Alex Brown",
        "message": "When will the sketch be ready?",
        "time": "3h",
        "image": null,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FF),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDE7FF),
        elevation: 0,
        title: const Text(
          "Messages",
          style: TextStyle(
            color: Color(0xFF2E2A47),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      /// CHAT LIST
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];

          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(name: chat["name"]),
                ),
              );
            },

            /// PROFILE IMAGE
            leading: chat["image"] != null
                ? CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(chat["image"]),
                  )
                : CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFD9CCFF),
                    child: Text(
                      chat["name"][0],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

            /// NAME + MESSAGE
            title: Text(
              chat["name"],
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),

            subtitle: Text(
              chat["message"],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            trailing: Text(
              chat["time"],
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          );
        },
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String name;

  const ChatScreen({super.key, required this.name});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();

  List<Map<String, dynamic>> messages = [
    {"text": "Hi! Any progress update?", "isMe": false},
    {"text": "Yes, I finished the base sketch today.", "isMe": true},
    {"text": "Wow great! Can't wait to see it.", "isMe": false},
  ];

  void sendMessage() {
    if (messageController.text.isEmpty) return;

    setState(() {
      messages.add({"text": messageController.text, "isMe": true});
    });

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FF),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDE7FF),
        title: Text(
          widget.name,
          style: const TextStyle(color: Color(0xFF2E2A47)),
        ),
      ),

      /// CHAT
      body: Column(
        children: [
          /// MESSAGE LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                return Align(
                  alignment: msg["isMe"]
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: msg["isMe"]
                          ? const Color(0xFFD9CCFF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(msg["text"]),
                  ),
                );
              },
            ),
          ),

          /// MESSAGE INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(
                      hintText: "Message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF8E7CFF)),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
