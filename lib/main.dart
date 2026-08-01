import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: 'Wander Local',
    home: HomePage(),
    debugShowCheckedModeBanner: false,
  ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const AmbientBackground(),
          const TopBar(),
          const Center(
            child: Text(
              'Empty Body',
              style: TextStyle(color: Color(0xFFCCCCCC)),
            ),
          ),
          const FloatingTabBar(),
        ],
      ),
    );
  }
}

class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base linear gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFE8E9ED), // Light lavender-gray
                Color(0xFFEDEEF2), // Near white
                Color(0xFFE3E5EC), // Soft blue-gray
                Color(0xFFEAEBEF), // Pale cream-gray
              ],
            ),
          ),
        ),
        // Blurred circle blobs for frosted effect
        Positioned(
          top: -100,
          left: -100,
          width: 400,
          height: 400,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFD8D9E8), // Lavender
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -150,
          right: -150,
          width: 500,
          height: 500,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFDCE3EC), // Blue-gray
              ),
            ),
          ),
        ),
        Positioned(
          top: 200,
          right: 100,
          width: 300,
          height: 300,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEDE8E3), // Cream
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class GlassContainer extends StatelessWidget {
  final Widget child;
  final double blurSigma;
  final Color? fillColor;
  final double cornerRadius;
  final List<BoxShadow>? boxShadow;

  const GlassContainer({
    super.key,
    required this.child,
    this.blurSigma = 20,
    this.fillColor,
    this.cornerRadius = 24,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
      child: Container(
        decoration: BoxDecoration(
          color: fillColor ?? Colors.white.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(cornerRadius),
          boxShadow: boxShadow ??
              [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
        ),
        child: child,
      ),
    );
  }
}

class GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const GlassIconButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      blurSigma: 20,
      cornerRadius: 24,
      fillColor: Colors.white.withValues(alpha: 0.4),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 12,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: AnimatedScale(
                scale: 1.0,
                duration: const Duration(milliseconds: 150),
                child: Icon(
                  icon,
                  color: const Color(0xFF333333),
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileAvatarButton extends StatelessWidget {
  const ProfileAvatarButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      blurSigma: 20,
      cornerRadius: 24,
      fillColor: Colors.white.withValues(alpha: 0.4),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 12,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 2,
            ),
            gradient: const RadialGradient(
              colors: [Color(0xFFE0C3FC), Color(0xFF8EC5FC)],
              stops: [0.0, 1.0],
            ),
          ),
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [Color(0xFFE0C3FC), Color(0xFF8EC5FC)],
                    stops: [0.0, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 12,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: Chat/Message button
            GlassIconButton(
              icon: Icons.chat_bubble_outline,
              onPressed: () {},
            ),
            // Center: App Name - centered using Expanded + Center
            Expanded(
              child: Center(
                child: const Text(
                  'Wander Local',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),
            ),
            // Right: Profile Avatar
            const ProfileAvatarButton(),
          ],
        ),
      ),
    );
  }
}

class FloatingTabBar extends StatefulWidget {
  const FloatingTabBar({super.key});

  @override
  State<FloatingTabBar> createState() => _FloatingTabBarState();
}

class _FloatingTabBarState extends State<FloatingTabBar> {
  int _selectedIndex = 0;

  static const List<TabItem> _tabItems = [
    TabItem(icon: Icons.explore_outlined, label: 'Discover'),
    TabItem(icon: Icons.settings_brightness_outlined, label: 'View'),
    TabItem(icon: Icons.auto_awesome_outlined, label: 'Style'),
    TabItem(icon: Icons.person_outlined, label: 'Profile'),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 24,
      left: 16,
      right: 16,
      child: GlassContainer(
        blurSigma: 25,
        cornerRadius: 32,
        fillColor: Colors.white.withValues(alpha: 0.45),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.3),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (int i = 0; i < _tabItems.length; i++)
                GlassTabItem(
                  tabIndex: i,
                  tabIndexSelected: _selectedIndex,
                  tabItem: _tabItems[i],
                  onTap: _onTabTapped,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class GlassTabItem extends StatelessWidget {
  final int tabIndex;
  final int tabIndexSelected;
  final TabItem tabItem;
  final Function(int) onTap;

  const GlassTabItem({
    super.key,
    required this.tabIndex,
    required this.tabIndexSelected,
    required this.tabItem,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = tabIndex == tabIndexSelected;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: isSelected ? 160 : 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.black.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(isSelected ? 24 : 24),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTap(tabIndex),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: isSelected ? const EdgeInsets.symmetric(horizontal: 8) : EdgeInsets.zero,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedOpacity(
                  opacity: isSelected ? 1.0 : 0.6,
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    tabItem.icon,
                    color: isSelected ? Colors.white : const Color(0xFF333333),
                    size: 22,
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 8),
                  Text(
                    tabItem.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TabItem {
  final IconData icon;
  final String label;

  const TabItem({
    required this.icon,
    required this.label,
  });
}