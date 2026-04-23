import 'package:flutter/material.dart';

enum UserRole { artist, viewer }

Future<UserRole?> showRoleSelectionSheet(BuildContext context) {
  UserRole selectedRole = UserRole.artist;

  return showModalBottomSheet<UserRole>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.65,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Select Your Role',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Choose how you want to use Artiora',
                  style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 30),

                _roleTile(
                  title: 'Artist',
                  subtitle: 'Create & showcase your art',
                  icon: Icons.brush,
                  selected: selectedRole == UserRole.artist,
                  onTap: () => setState(() => selectedRole = UserRole.artist),
                ),

                const SizedBox(height: 16),

                _roleTile(
                  title: 'Viewer',
                  subtitle: 'Explore and support artists',
                  icon: Icons.remove_red_eye,
                  selected: selectedRole == UserRole.viewer,
                  onTap: () => setState(() => selectedRole = UserRole.viewer),
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B6CFF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, selectedRole);
                    },
                    child: const Text(
                      'Continue',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

Widget _roleTile({
  required String title,
  required String subtitle,
  required IconData icon,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? const Color(0xFF7B6CFF) : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: const Color(0xFF7B6CFF)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
          if (selected)
            const Icon(Icons.check_circle, color: Color(0xFF7B6CFF)),
        ],
      ),
    ),
  );
}
