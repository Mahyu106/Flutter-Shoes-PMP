import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../widgets/auto_carousel.dart';
import '../widgets/menu_grid.dart';
import '../widgets/drawer.dart';
import 'login_page.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      const MenuItem(label: 'Profil', icon: Icons.person_outline_rounded),
      const MenuItem(label: 'Katalog', icon: Icons.grid_view_rounded),
      const MenuItem(label: 'Keranjang', icon: Icons.shopping_bag_outlined),
      const MenuItem(label: 'Pembayaran', icon: Icons.credit_card_outlined),
      const MenuItem(label: 'Jadwal', icon: Icons.calendar_today_outlined),
      const MenuItem(label: 'Pengumuman', icon: Icons.campaign_outlined),
    ];

    return Scaffold(
      backgroundColor: AppTheme.black,
      drawer: AppDrawer(
      onHome: () { /* scroll ke atas */ },
      onProfile: () { /* navigate ke profil */ },
      onLogout: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
        );
      },
    ),
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            pinned: true,
            backgroundColor: AppTheme.black,
            elevation: 0,
            leading: Builder(
              builder: (context) => IconButton(
              icon: const Icon(Icons.menu_rounded, color: AppTheme.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
            ),
            title: const Text(
              'YU SHOES',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: AppTheme.white,
                letterSpacing: 6,
              ),
            ),
            centerTitle: true,
            actions: [
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none_rounded,
                        color: AppTheme.white),
                    onPressed: () {},
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppTheme.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  // Greeting
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello,',
                            style: TextStyle(
                              color: AppTheme.lightGrey,
                              fontSize: 14,
                            ),
                          ),
                          const Text(
                            'Wahyu',
                            style: TextStyle(
                              color: AppTheme.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: AppTheme.accent.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.diamond_outlined,
                                color: AppTheme.accent, size: 14),
                            SizedBox(width: 4),
                            Text(
                              'GOLD',
                              style: TextStyle(
                                color: AppTheme.accent,
                                fontSize: 10,
                                letterSpacing: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Carousel
                  const AutoCarousel(),
                  const SizedBox(height: 32),
                  // Section title
                  Row(
                    children: [
                      const Text(
                        'MENU',
                        style: TextStyle(
                          color: AppTheme.white,
                          fontSize: 12,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: AppTheme.mediumGrey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Menu grid
                  MenuGrid(items: menuItems),
                  const SizedBox(height: 32),
                  // Featured section
                  const Text(
                    'FEATURED',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 12,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Featured product card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.darkGrey,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.white.withOpacity(0.06),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppTheme.accent.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: const Text(
                                  'NEW ARRIVAL',
                                  style: TextStyle(
                                    color: AppTheme.accent,
                                    fontSize: 9,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Phantom\nRunner X',
                                style: TextStyle(
                                  color: AppTheme.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  height: 1.1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Rp 1.299.000',
                                style: TextStyle(
                                  color: AppTheme.lightGrey,
                                  fontSize: 13,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              Text(
                                'Rp 899.000',
                                style: const TextStyle(
                                  color: AppTheme.accent,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: Size.zero,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                  ),
                                  child: const Text(
                                    'ADD TO CART',
                                    style: TextStyle(fontSize: 10),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: AppTheme.mediumGrey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.sports_handball_rounded,
                            size: 48,
                            color: AppTheme.white.withOpacity(0.15),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          border: Border(
            top: BorderSide(color: AppTheme.white.withOpacity(0.08), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.accent,
          unselectedItemColor: AppTheme.lightGrey,
          selectedLabelStyle: const TextStyle(fontSize: 9, letterSpacing: 1),
          unselectedLabelStyle: const TextStyle(fontSize: 9, letterSpacing: 1),
          currentIndex: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_rounded),
              label: 'SEARCH',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              activeIcon: Icon(Icons.shopping_bag_rounded),
              label: 'CART',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'PROFILE',
            ),
          ],
          onTap: (_) {},
        ),
      ),
    );
  }
}