import 'package:flutter/material.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isDark = theme.brightness == Brightness.dark;

    final bg = isDark ? theme.colorScheme.surface : const Color(0xFFF6F7F9);

    final services = [
      (
        Icons.favorite_outline,
        'Cardiovascular Care',
        'Advanced, non-invasive diagnostics and personalized treatment plans.',
      ),
      (
        Icons.health_and_safety_outlined,
        'Executive Checkups',
        'Comprehensive executive screening tailored to your lifestyle.',
      ),
      (
        Icons.local_hospital_outlined,
        'Same‑day Appointments',
        'Concierge access with priority scheduling and minimal wait time.',
      ),
      (
        Icons.biotech_outlined,
        'On‑site Lab & Imaging',
        'Rapid results with in‑house lab testing and imaging.',
      ),
      (
        Icons.public,
        'International Patients',
        'Seamless coordination for traveling patients and VIP care.',
      ),
      (
        Icons.vaccines_outlined,
        'Preventive Medicine',
        'Genetic risk profiling and long‑term wellness planning.',
      ),
    ];

    int columns() {
      if (width >= 1100) return 3;
      if (width >= 700) return 2;
      return 1;
    }

    return Container(
      color: bg,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'ELITE SERVICES',
                  style: theme.textTheme.labelLarge?.copyWith(
                    letterSpacing: 2,
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Premium Medical Services',
                  style: theme.textTheme.displayLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Text(
                    'Experience our comprehensive concierge medical services, blending clinical excellence with the comfort and privacy you expect.',
                    style: theme.textTheme.bodyLarge?.copyWith(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 36),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final availableWidth = constraints.maxWidth;
                    final cardWidth =
                        availableWidth < 600
                            ? availableWidth
                            : (availableWidth - (columns() - 1) * 20) /
                                columns();

                    return Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        for (final s in services)
                          SizedBox(
                            width: cardWidth,
                            child: _ServiceCard(
                              icon: s.$1,
                              title: s.$2,
                              desc: s.$3,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.surface;
    final shadow = _hover ? 18.0 : 8.0;
    final border = theme.colorScheme.outlineVariant.withValues(alpha: 0.6);

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..translate(0.0, _hover ? -4.0 : 0.0),
        decoration: BoxDecoration(
          color: base,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: shadow,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(widget.icon, color: theme.colorScheme.secondary),
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.desc, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Learn more'),
            ),
          ],
        ),
      ),
    );
  }
}
