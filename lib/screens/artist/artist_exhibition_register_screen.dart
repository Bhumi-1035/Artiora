import 'package:artiora/screens/artist/artist_connect_screen.dart';
import 'package:artiora/screens/artist/ticket_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExhibitionRegisterScreen extends StatefulWidget {
  const ExhibitionRegisterScreen({super.key});

  @override
  State<ExhibitionRegisterScreen> createState() =>
      _ExhibitionRegisterScreenState();
}

class _ExhibitionRegisterScreenState extends State<ExhibitionRegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  String selectedTicket = "General";
  bool agreeUpdates = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFE6F7),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  color: const Color(0xFF6F5AA8),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              const SizedBox(height: 0.1),

              CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xFFDCCDF4),
                child: const Icon(
                  Icons.palette,
                  size: 32,
                  color: Color(0xFF7E6BBF),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "RSVP for the\nAnnual Artiora Showcase 2026",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF5F4B8B),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "April 18, 2026 • Artiora Gallery, New York",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: const Color(0xFF7E6BBF),
                ),
              ),

              const SizedBox(height: 18),

              /// WHITE CARD WITH BORDER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFFD6C8F3),
                    width: 1.2,
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Reserve your spot and connect with inspiring artists.",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: const Color(0xFF6F5AA8),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// FULL NAME
                      _buildTextField(
                        controller: nameController,
                        label: "Full Name",
                      ),

                      const SizedBox(height: 16),

                      /// EMAIL
                      _buildTextField(
                        controller: emailController,
                        label: "Email Address",
                        isEmail: true,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "Select Ticket Type",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5F4B8B),
                        ),
                      ),

                      const SizedBox(height: 12),

                      _ticketOption(
                        title: "General Admission",
                        price: "\$25",
                        subtitle: "Access to all exhibition areas",
                        value: "General",
                      ),

                      const SizedBox(height: 10),

                      _ticketOption(
                        title: "VIP Admission",
                        price: "\$60",
                        subtitle:
                            "Priority access, artist meet & greet, VIP lounge",
                        value: "VIP",
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "Message for the organizers (optional)",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF5F4B8B),
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextFormField(
                        controller: messageController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: "Looking forward to the exhibition!",
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFFD6C8F3),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFFB8A4F4),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Checkbox(
                            value: agreeUpdates,
                            activeColor: const Color(0xFF9C8CE3),
                            onChanged: (value) {
                              setState(() {
                                agreeUpdates = value!;
                              });
                            },
                          ),
                          Expanded(
                            child: Text(
                              "I agree to receive event updates and reminders",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: const Color(0xFF6F5AA8),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// CONFIRM → BLANK SCREEN
                      SizedBox(
                        width: double.infinity,
                        child: GestureDetector(
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const BlankScreen(),
                                ),
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: const LinearGradient(
                                colors: [Color(0xFFB8A4F4), Color(0xFF9C8CE3)],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "✓ Confirm RSVP",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool isEmail = false,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter $label";
        }
        if (isEmail && !value.contains("@")) {
          return "Enter valid email";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: label,
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFD6C8F3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFB8A4F4), width: 1.5),
        ),
      ),
    );
  }

  Widget _ticketOption({
    required String title,
    required String price,
    required String subtitle,
    required String value,
  }) {
    final bool isSelected = selectedTicket == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTicket = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB8A4F4)
                : const Color(0xFFD6C8F3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: const Color(0xFF9C8CE3),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$title  $price",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF5F4B8B),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: const Color(0xFF7E6BBF),
                    ),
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

class BlankScreen extends StatelessWidget {
  const BlankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEFE6F7), Color(0xFFE6DBF4)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                /// TOP ICON
                CircleAvatar(
                  radius: 45,
                  backgroundColor: const Color(0xFFD8F0DF),
                  child: const Icon(
                    Icons.check,
                    size: 60,
                    color: Color(0xFF3AA76D),
                  ),
                ),

                const SizedBox(height: 20),

                /// TITLE
                Text(
                  "You're All Set!",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF5F4B8B),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Thank you for reserving your spot for the Annual Artiora Showcase 2026.\n\nWe look forward to seeing you there!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF6F5AA8),
                  ),
                ),

                const SizedBox(height: 25),

                /// EVENT CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Annual Artiora Showcase 2026",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5F4B8B),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 18,
                            color: Color(0xFF8A79C9),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Artiora Gallery, New York, NY",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: const Color(0xFF6F5AA8),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: Color(0xFF8A79C9),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "April 25 - 28, 2026",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: const Color(0xFF6F5AA8),
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "General Admission  \$25",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF5F4B8B),
                            ),
                          ),
                          Text(
                            "#8213",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF8A79C9),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// INFO BOXES
                Row(
                  children: [
                    _infoBox(
                      icon: Icons.calendar_month,
                      title: "Event Added to Calendar",
                      subtitle: "A reminder has been added to your calendar.",
                    ),
                    const SizedBox(width: 10),
                    _infoBox(
                      icon: Icons.email,
                      title: "Confirmation Email Sent",
                      subtitle:
                          "Check your email for your event ticket and details.",
                    ),
                    const SizedBox(width: 10),
                    _infoBox(
                      icon: Icons.help_outline,
                      title: "Questions?",
                      subtitle:
                          "Contact the organizers if you need assistance.",
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// DONE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ArtistConnectScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(),
                    ),
                  ),
                ),

                /// VIEW TICKET BUTTON
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TicketScreen()),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(
                        255,
                        73,
                        51,
                        174,
                      ).withOpacity(0.8),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        "View My Ticket",
                        style: GoogleFonts.poppins(
                          color: const Color.fromARGB(255, 229, 225, 239),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoBox({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF8A79C9)),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF5F4B8B),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: const Color(0xFF6F5AA8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
