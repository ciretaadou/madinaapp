import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class LogoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showLogo;
  final VoidCallback? onLogoTap;

  const LogoAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.showLogo = true,
    this.onLogoTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          if (showLogo) ...[
            InkWell(
              onTap: onLogoTap ?? () {
                // Navigation vers la page d'accueil
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  'assets/images/logo.png',
                  height: 32,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Text(title),
        ],
      ),
      elevation: 1,
      backgroundColor: AppTheme.primaryColor,
      foregroundColor: Colors.white,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
