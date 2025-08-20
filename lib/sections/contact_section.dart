import 'package:flutter/material.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bg = BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors:
            theme.brightness == Brightness.dark
                ? [const Color(0xFF0B1022), const Color(0xFF0A0E21)]
                : [const Color(0xFFF8FAFF), Colors.white],
      ),
    );

    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.2 : 0.5,
      ),
      labelStyle: TextStyle(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: theme.colorScheme.secondary, width: 1.6),
      ),
    );

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        decoration: bg,
        child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = MediaQuery.of(context).size.width;
                  final isMobile = width < 600;
                  final isTablet = width >= 600 && width < 900;
                  final isNarrow = isMobile || isTablet;
                  return Column(
                    children: [
                      Text(
                        'GET IN TOUCH',
                        style: theme.textTheme.labelLarge?.copyWith(
                          letterSpacing: 2,
                          color: theme.colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Contact Us',
                        style: theme.textTheme.displayLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                          'We are here to assist you with any inquiries or appointments.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: isMobile ? 16 : 18,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      const SizedBox(height: 40),
                      isNarrow
                          ? Column(
                              children: [
                                // Form
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: theme.colorScheme.outlineVariant,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.08),
                                        blurRadius: 14,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                                  child: Column(
                                    children: [
                                      TextField(decoration: deco('Your Name')),
                                      const SizedBox(height: 16),
                                      TextField(decoration: deco('Your Email')),
                                      const SizedBox(height: 16),
                                      TextField(decoration: deco('Phone')),
                                      const SizedBox(height: 16),
                                      TextField(
                                        maxLines: isMobile ? 3 : 4,
                                        decoration: deco('Your Message'),
                                      ),
                                      const SizedBox(height: 20),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.icon(
                                          onPressed: () {},
                                          icon: const Icon(Icons.send),
                                          label: const Text('Send Message'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 24),
                                // Info card
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: theme.colorScheme.outlineVariant,
                                    ),
                                  ),
                                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _infoRow(
                                        context,
                                        Icons.location_on_outlined,
                                        'Address',
                                        '123 Royal Avenue, Suite 500, Dubai',
                                      ),
                                      const SizedBox(height: 12),
                                      _infoRow(
                                        context,
                                        Icons.phone_outlined,
                                        'Phone',
                                        '+971 4 123 4567',
                                      ),
                                      const SizedBox(height: 12),
                                      _infoRow(
                                        context,
                                        Icons.email_outlined,
                                        'Email',
                                        'care@luxclinic.com',
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'Hours',
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(fontWeight: FontWeight.w700),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Mon–Fri: 8:00–19:00\nSat: 9:00–16:00\nSun: Closed',
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                      if (!isMobile) ...[  
                                        const SizedBox(height: 16),
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            height: 120,
                                            color: theme
                                                .colorScheme
                                                .surfaceContainerHighest
                                                .withValues(alpha: 0.5),
                                            child: Center(
                                              child: Text(
                                                'Map Placeholder',
                                                style: theme.textTheme.labelMedium,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Form
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: theme.colorScheme.outlineVariant,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.08),
                                          blurRadius: 14,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      children: [
                                        TextField(decoration: deco('Your Name')),
                                        const SizedBox(height: 16),
                                        TextField(decoration: deco('Your Email')),
                                        const SizedBox(height: 16),
                                        TextField(decoration: deco('Phone')),
                                        const SizedBox(height: 16),
                                        TextField(
                                          maxLines: 4,
                                          decoration: deco('Your Message'),
                                        ),
                                        const SizedBox(height: 20),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: FilledButton.icon(
                                            onPressed: () {},
                                            icon: const Icon(Icons.send),
                                            label: const Text('Send Message'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),
                                // Info card
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: theme.colorScheme.outlineVariant,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _infoRow(
                                          context,
                                          Icons.location_on_outlined,
                                          'Address',
                                          '123 Royal Avenue, Suite 500, Dubai',
                                        ),
                                        const SizedBox(height: 12),
                                        _infoRow(
                                          context,
                                          Icons.phone_outlined,
                                          'Phone',
                                          '+971 4 123 4567',
                                        ),
                                        const SizedBox(height: 12),
                                        _infoRow(
                                          context,
                                          Icons.email_outlined,
                                          'Email',
                                          'care@luxclinic.com',
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'Hours',
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(fontWeight: FontWeight.w700),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Mon–Fri: 8:00–19:00\nSat: 9:00–16:00\nSun: Closed',
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                        const SizedBox(height: 16),
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            height: 140,
                                            color: theme
                                                .colorScheme
                                                .surfaceContainerHighest
                                                .withValues(alpha: 0.5),
                                            child: Center(
                                              child: Text(
                                                'Map Placeholder',
                                                style: theme.textTheme.labelMedium,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ],
                  );
                },
              ),
        ),
      ),
    );
  }

  Widget _infoRow(
    BuildContext context,
    IconData icon,
    String title,
    String value,
  ) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: theme.colorScheme.secondary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
