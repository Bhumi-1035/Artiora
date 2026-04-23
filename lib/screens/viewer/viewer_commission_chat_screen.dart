import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewerCommissionChatScreen extends StatefulWidget {
  final String image;
  final String title;
  final String artist;

  const ViewerCommissionChatScreen({
    super.key,
    required this.image,
    required this.title,
    required this.artist,
  });

  @override
  State<ViewerCommissionChatScreen> createState() =>
      _ViewerCommissionChatScreenState();
}

class _ViewerCommissionChatScreenState
    extends State<ViewerCommissionChatScreen> {
  final TextEditingController controller = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  late String chatId;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    chatId =
        "${_auth.currentUser?.uid ?? "guest"}_${widget.artist}_${widget.title}";
    _addDummyMessagesIfEmpty();
  }

  /// Insert initial dummy messages only once
  Future<void> _addDummyMessagesIfEmpty() async {
    final snapshot = await _firestore
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .get();

    if (snapshot.docs.isEmpty) {
      await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .add({
            "text": "Hi! I'm working on your artwork.",
            "isMe": false,
            "timestamp": FieldValue.serverTimestamp(),
          });

      await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .add({
            "text": "Great! Can't wait to see it 😍",
            "isMe": true,
            "timestamp": FieldValue.serverTimestamp(),
          });
    }
  }

  /// Smart contextual reply generator
  String generateReply(String message) {
    String lower = message.toLowerCase();

    List<String> greetingReplies = [
      "Hello! 😊 What details would you like to add?",
      "Hi there! Tell me more about your idea.",
      "Hey! I'm excited to work on this.",
    ];

    List<String> priceReplies = [
      "The pricing depends on size and detailing.",
      "Let me calculate the price and confirm shortly.",
      "I'll share the quotation soon.",
    ];

    List<String> timeReplies = [
      "It should be ready in 3–5 days.",
      "I'll need a few days to complete it.",
      "Expected delivery is within this week.",
    ];

    List<String> appreciationReplies = [
      "That means a lot, thank you!",
      "I'm glad you liked it 😊",
      "Happy to hear that!",
    ];

    List<String> defaultReplies = [
      "Got it! I'll make a note of that.",
      "Thanks for the information.",
      "That helps a lot.",
      "Understood 👍",
      "Perfect, working on it.",
    ];

    if (lower.contains("hello") || lower.contains("hi")) {
      return greetingReplies[_random.nextInt(greetingReplies.length)];
    } else if (lower.contains("price") || lower.contains("cost")) {
      return priceReplies[_random.nextInt(priceReplies.length)];
    } else if (lower.contains("when") ||
        lower.contains("time") ||
        lower.contains("delivery")) {
      return timeReplies[_random.nextInt(timeReplies.length)];
    } else if (lower.contains("love") ||
        lower.contains("like") ||
        lower.contains("thank")) {
      return appreciationReplies[_random.nextInt(appreciationReplies.length)];
    } else {
      return defaultReplies[_random.nextInt(defaultReplies.length)];
    }
  }

  void sendMessage() async {
    if (controller.text.trim().isEmpty) return;

    String userMessage = controller.text.trim();

    await _firestore.collection("chats").doc(chatId).collection("messages").add(
      {
        "text": userMessage,
        "isMe": true,
        "timestamp": FieldValue.serverTimestamp(),
      },
    );

    controller.clear();

    /// Generate contextual reply after short delay
    Future.delayed(const Duration(seconds: 1), () async {
      String reply = generateReply(userMessage);

      // Prevent echo
      if (reply.toLowerCase() == userMessage.toLowerCase()) {
        reply = "Thank you for the message 😊";
      }

      await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .add({
            "text": reply,
            "isMe": false,
            "timestamp": FieldValue.serverTimestamp(),
          });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.artist,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            /// IMAGE PREVIEW
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                widget.image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            /// CHAT AREA
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _firestore
                    .collection("chats")
                    .doc(chatId)
                    .collection("messages")
                    .orderBy("timestamp")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final messages = snapshot.data!.docs;

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg =
                          messages[index].data() as Map<String, dynamic>;

                      return Align(
                        alignment: msg["isMe"]
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: msg["isMe"]
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFB89CFF),
                                      Color(0xFF8B7FD6),
                                    ],
                                  )
                                : null,
                            color: msg["isMe"] ? null : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            msg["text"] ?? "",
                            style: TextStyle(
                              color: msg["isMe"] ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            /// INPUT FIELD
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: "Type a message...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: sendMessage,
                    child: const Icon(Icons.send, color: Color(0xFF8B7FD6)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
