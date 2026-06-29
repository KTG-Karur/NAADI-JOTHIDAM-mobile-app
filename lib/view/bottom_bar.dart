// view/bottom_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';
import 'home.dart';
import 'services.dart';
import 'astrologer.dart';
import 'videos.dart';
import 'about.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Navigation labels - These will be recomputed when language changes
  List<BottomNavigationBarItem> _getNavItems() {
    return [
      _buildNavItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
        label: _isEnglish ? "Home" : "முகப்பு",
        index: 0,
      ),
      _buildNavItem(
        icon: Icons.menu_book_outlined,
        activeIcon: Icons.menu_book,
        label: _isEnglish ? "Services" : "சேவைகள்",
        index: 1,
      ),
      _buildNavItem(
        icon: Icons.person_outline,
        activeIcon: Icons.person,
        label: _isEnglish ? "Astrologer" : "ஜோதிடர்",
        index: 2,
      ),
      _buildNavItem(
        icon: Icons.video_library_outlined,
        activeIcon: Icons.video_library,
        label: _isEnglish ? "Videos" : "வீடியோக்கள்",
        index: 3,
      ),
      _buildNavItem(
        icon: Icons.info_outline,
        activeIcon: Icons.info,
        label: _isEnglish ? "About" : "பற்றி",
        index: 4,
      ),
    ];
  }

  // List of pages
  final List<Widget> _pages = [
    const HomePage(),
    const Services(),
    const Astrologer(),
    const Videos(),
    const About(),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          switchInCurve: Curves.easeInOut,
          switchOutCurve: Curves.easeInOut,
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.05, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Container(
            key: ValueKey<int>(_selectedIndex),
            child: _pages[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 500),
        tween: Tween<double>(begin: 0.8, end: 1.0),
        curve: Curves.elasticOut,
        builder: (context, value, child) {
          return Transform.scale(
            scaleX: value,
            scaleY: value,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 20,
                    offset: const Offset(0, -8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                child: Obx(
                  () => BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    currentIndex: _selectedIndex,
                    onTap: _onItemTapped,
                    backgroundColor: Colors.white,
                    elevation: 0,
                    selectedItemColor: Colors.red.shade700,
                    unselectedItemColor: Colors.grey.shade500,
                    selectedLabelStyle: GoogleFonts.poppins(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                    unselectedLabelStyle: GoogleFonts.poppins(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.normal,
                    ),
                    showSelectedLabels: true,
                    showUnselectedLabels: true,
                    items: _getNavItems(),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(_selectedIndex == index ? 6.w : 8.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _selectedIndex == index
              ? Colors.red.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Icon(icon, size: _selectedIndex == index ? 22.sp : 20.sp),
      ),
      activeIcon: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.red.withOpacity(0.15),
        ),
        child: Icon(activeIcon, size: 22.sp, color: Colors.red.shade700),
      ),
      label: label,
    );
  }
}
