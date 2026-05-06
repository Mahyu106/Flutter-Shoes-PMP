import 'dart:async';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class CarouselItem {
  final String title;
  final String subtitle;
  final String tag;
  final Color bgColor;

  const CarouselItem({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.bgColor,
  });
}

class AutoCarousel extends StatefulWidget {
  const AutoCarousel({super.key});

  @override
  State<AutoCarousel> createState() => _AutoCarouselState();
}

class _AutoCarouselState extends State<AutoCarousel> {
  final PageController _pageCtrl = PageController(viewportFraction: 0.88);
  int _current = 0;
  Timer? _timer;

  final List<CarouselItem> _items = const [
    CarouselItem(
      title: 'NEW SEASON\nCOLLECTION',
      subtitle: 'Up to 40% off on selected styles',
      tag: 'SS 2026',
      bgColor: Color(0xFF1A1A1A),
    ),
    CarouselItem(
      title: 'AKADEMIK\nPROMO',
      subtitle: 'Special discount for students',
      tag: 'EXCLUSIVE',
      bgColor: Color(0xFF1C1810),
    ),
    CarouselItem(
      title: 'LIMITED\nEDITION',
      subtitle: 'Only 50 pairs available worldwide',
      tag: 'RARE',
      bgColor: Color(0xFF101A18),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      final next = (_current + 1) % _items.length;
      _pageCtrl.animateToPage(
        next,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              final isActive = index == _current;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: isActive ? 0 : 8,
                ),
                decoration: BoxDecoration(
                  color: item.bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isActive
                        ? AppTheme.accent.withOpacity(0.3)
                        : Colors.transparent,
                    width: 1,
                  ),
                ),
                child: Stack(
                  children: [
                    // Background pattern
                    Positioned(
                      right: -20,
                      bottom: -20,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.white.withOpacity(0.04),
                            width: 30,
                          ),
                        ),
                      ),
                    ),
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppTheme.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(2),
                              border: Border.all(
                                  color: AppTheme.accent.withOpacity(0.4)),
                            ),
                            child: Text(
                              item.tag,
                              style: const TextStyle(
                                color: AppTheme.accent,
                                fontSize: 9,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            item.title,
                            style: const TextStyle(
                              color: AppTheme.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.subtitle,
                            style: TextStyle(
                              color: AppTheme.lightGrey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Shoe icon
                    Positioned(
                      right: 20,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Icon(
                          Icons.sports_handball_rounded,
                          size: 56,
                          color: AppTheme.white.withOpacity(0.06),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Dot indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _items.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _current == i ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _current == i ? AppTheme.accent : AppTheme.mediumGrey,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}