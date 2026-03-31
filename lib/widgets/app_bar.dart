import 'package:flutter/material.dart';
import '../theme.dart';
import '../screens/profile_screen.dart';

class AtelierAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final bool showProfileAvatar;

  const AtelierAppBar({
    super.key,
    this.title,
    this.actions,
    this.showProfileAvatar = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.menu, size: 22),
        onPressed: () {},
      ),
      title: Text(title ?? 'The Digital Atelier'),
      actions: [
        if (showProfileAvatar) ...[
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
        ...?actions,
      ],
    );
  }
}