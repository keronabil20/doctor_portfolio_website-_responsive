import 'package:flutter/material.dart';
import 'dart:ui';

class HeaderSection extends StatefulWidget {
  final Function(String) onNavigate;
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const HeaderSection({
    super.key,
    required this.onNavigate,
    this.isDarkMode = false,
    required this.onThemeToggle,
  });

  @override
  State<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<HeaderSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;
    final isTablet = width >= 768 && width < 1024;
    final theme = Theme.of(context);

    return SlideTransition(
      position: _slideAnimation,
      child: Material(
        color: Colors.transparent,
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color:
                widget.isDarkMode
                    ? const Color(0xFF0B1022).withValues(alpha: 0.85)
                    : theme.colorScheme.surface.withValues(alpha: 0.92),
            boxShadow: [
              BoxShadow(
                color: (widget.isDarkMode ? Colors.white : Colors.black)
                    .withValues(alpha: 0.08),
                blurRadius: 18,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: SafeArea(
                bottom: false,
                child: _buildHeaderContent(
                  context,
                  isMobile || isTablet,
                  theme,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderContent(
    BuildContext context,
    bool compact,
    ThemeData theme,
  ) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Center(
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Animated Logo/Brand
                _buildAnimatedLogo(context),
                const SizedBox(width: 12),

                // Right side content takes remaining space and adapts
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child:
                        compact
                            ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildThemeToggle(),
                                _buildMobileMenuButton(),
                              ],
                            )
                            : Wrap(
                              alignment: WrapAlignment.end,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 4,
                              runSpacing: 4,
                              children: [
                                ..._buildDesktopNavigation(context),
                                _buildThemeToggle(),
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

  Widget _buildAnimatedLogo(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFFFD700), const Color(0xFFFFA500)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.local_hospital,
                  color: widget.isDarkMode ? Colors.black : Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Luxury Medical',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color:
                          widget.isDarkMode
                              ? Colors.white
                              : const Color(0xFF0A0E21),
                    ),
                  ),
                  Text(
                    'Clinic',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFFFFD700),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildDesktopNavigation(BuildContext context) {
    final navItems = [
      ('Home', 'hero', Icons.home),
      ('Doctor', 'doctor', Icons.person),
      ('Services', 'services', Icons.medical_services),
      ('Mission', 'mission', Icons.flag),
      ('About', 'clinic', Icons.info),
      ('Contact', 'contact', Icons.contact_mail),
    ];

    return [
      ...navItems.map((item) => _buildNavItem(context, item.$1, item.$2)),
      const SizedBox(width: 8),
      _buildBookNowButton(),
    ];
  }

  Widget _buildBookNowButton() {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 300),
      tween: Tween(begin: 1.0, end: 1.0),
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => widget.onNavigate('booking'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.calendar_today, size: 16),
                  SizedBox(width: 8),
                  Text(
                    'Book Now',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildThemeToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: IconButton(
        onPressed: widget.onThemeToggle,
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Icon(
            widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            key: ValueKey(widget.isDarkMode),
            color: widget.isDarkMode ? Colors.white : const Color(0xFF0A0E21),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileMenuButton() {
    return IconButton(
      icon: Icon(
        Icons.menu,
        color: widget.isDarkMode ? Colors.white : const Color(0xFF0A0E21),
      ),
      onPressed: () => _showMobileMenu(context),
    );
  }

  Widget _buildNavItem(BuildContext context, String title, String section) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: TextButton(
        onPressed: () => widget.onNavigate(section),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color:
                widget.isDarkMode
                    ? Colors.white
                    : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor:
          widget.isDarkMode ? const Color(0xFF1A1F38) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder:
          (context) => Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                _buildMobileNavItem(context, 'Home', 'hero'),
                _buildMobileNavItem(context, 'About', 'doctor'),
                _buildMobileNavItem(context, 'Services', 'services'),
                _buildMobileNavItem(context, 'Clinic', 'clinic'),
                _buildMobileNavItem(context, 'Reviews', 'testimonials'),
                _buildMobileNavItem(context, 'FAQ', 'faq'),
                _buildMobileNavItem(context, 'Contact', 'contact'),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        widget.onNavigate('booking');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_today, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            'Book Appointment',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildMobileNavItem(
    BuildContext context,
    String title,
    String section,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color:
            widget.isDarkMode
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.grey.withValues(alpha: 0.05),
      ),
      child: ListTile(
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: widget.isDarkMode ? Colors.white : const Color(0xFF0A0E21),
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: widget.isDarkMode ? Colors.white54 : Colors.grey,
        ),
        onTap: () {
          Navigator.pop(context);
          widget.onNavigate(section);
        },
      ),
    );
  }
}
