import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// ================= EDIT PROFILE SCREEN =================
class EditProfileScreen extends StatefulWidget {
  final String name;
  final String username;
  final String bio;
  final Color profileColor;
  final File? profileImage;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.username,
    required this.bio,
    required this.profileColor,
    this.profileImage,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController usernameController;
  late TextEditingController bioController;

  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    usernameController = TextEditingController(text: widget.username);
    bioController = TextEditingController(text: widget.bio);
    _selectedImage = widget.profileImage;
  }

  /// ================= PICK IMAGE =================
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  /// ================= SAVE =================
  void _saveProfile() {
    Navigator.pop(context, {
      "name": nameController.text.trim(),
      "username": usernameController.text.trim(),
      "bio": bioController.text.trim(),
      "profileImage": _selectedImage,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 12),

              /// ================= TOP BAR =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Color(0xFF2E2A47),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E2A47),
                    ),
                  ),
                  GestureDetector(
                    onTap: _saveProfile,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDE7FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Save",
                        style: TextStyle(
                          color: Color(0xFF7B7697),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// ================= PROFILE IMAGE =================
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 54,
                    backgroundColor: const Color(0xFFEDE7FF),
                    backgroundImage: _selectedImage != null
                        ? FileImage(_selectedImage!)
                        : null,
                    child: _selectedImage == null
                        ? const Icon(
                            Icons.person,
                            size: 48,
                            color: Color(0xFFB28CF6),
                          )
                        : null,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF9ED29E),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              /// ================= CHANGE PHOTO =================
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE7FF),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.camera_alt_outlined, color: Color(0xFF7B7697)),
                      SizedBox(width: 8),
                      Text(
                        "Change Photo",
                        style: TextStyle(
                          color: Color(0xFF7B7697),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// ================= NAME FIELD =================
              _InputField(
                label: "Name",
                controller: nameController,
                suffixIcon: Icons.check_circle,
              ),

              const SizedBox(height: 16),

              /// ================= USERNAME FIELD =================
              _InputField(
                label: "Username",
                controller: usernameController,
                helper: "Your username",
              ),

              const SizedBox(height: 16),

              /// ================= BIO FIELD =================
              _InputField(
                label: "Bio",
                controller: bioController,
                maxLines: 3,
                showCounter: true,
              ),

              const SizedBox(height: 16),

              /// ================= WEBSITE (STATIC) =================
              _StaticField(label: "Website", value: "www.lisaart.com"),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

/// ================= INPUT FIELD =================
class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final String? helper;
  final IconData? suffixIcon;
  final bool showCounter;

  const _InputField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.helper,
    this.suffixIcon,
    this.showCounter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF7B7697))),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          maxLength: showCounter ? 150 : null,
          decoration: InputDecoration(
            helperText: helper,
            suffixIcon: suffixIcon != null
                ? Icon(suffixIcon, color: const Color(0xFF9ED29E))
                : null,
            filled: true,
            fillColor: const Color(0xFFF1ECFF),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}

/// ================= STATIC FIELD =================
class _StaticField extends StatelessWidget {
  final String label;
  final String value;

  const _StaticField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF7B7697))),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1ECFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(value, style: const TextStyle(color: Color(0xFF2E2A47))),
        ),
      ],
    );
  }
}
