import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class MenuItem {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  const MenuItem({
    required this.label,
    required this.icon,
    this.onTap,
  });
}

class MenuGrid extends StatelessWidget {
  final List<MenuItem> items;

  const MenuGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return MenuCard(item: item);
      },
    );
  }
}

class MenuCard extends StatefulWidget {
  final MenuItem item;
  const MenuCard({required this.item});

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool _Pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _Pressed = true),
      onTapUp: (_) {
        setState(() => _Pressed = false);
        widget.item.onTap?.call();
      },
      onTapCancel: () => setState(() => _Pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        decoration: BoxDecoration(
          color: _Pressed ? AppTheme.mediumGrey : AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _Pressed
                ? AppTheme.accent.withOpacity(0.3)
                :AppTheme.white.withOpacity(0.06),
                width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppTheme.mediumGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(widget.item.icon, color: AppTheme.accent, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              widget.item.label,
              style: const TextStyle(
                color: AppTheme.white,
                fontSize: 11,
                letterSpacing: 0.5,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

  

  