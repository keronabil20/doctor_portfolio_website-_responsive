import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 900;

    final bg = BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          theme.colorScheme.surface,
          theme.colorScheme.primary.withValues(alpha: 0.05),
        ],
      ),
    );

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Healthy Living is Fun With',
          style: theme.textTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.w300,
          ),
        ),
        Text(
          'Professional Healthcare',
          style: theme.textTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );

    final subtitle = Text(
      'Experience compassionate, world-class medical care in a modern facility designed for your comfort and well-being.',
      style: theme.textTheme.bodyLarge?.copyWith(fontSize: 18),
    );

    final ctas = Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.calendar_today),
          label: const Text('Book Now'),
        ),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.phone),
          label: const Text('Call Clinic'),
        ),
      ],
    );

    final highlights = Wrap(
      spacing: 16,
      runSpacing: 12,
      children: const [
        _Bullet(text: '24/7 Concierge'),
        _Bullet(text: 'Onsite Diagnostics'),
        _Bullet(text: 'Executive Checkups'),
        _Bullet(text: 'International Patients'),
      ],
    );

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Image.asset('assets/images/doctor_setting.png'),
      ),
    );

    return Container(
      decoration: bg,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
          child:
              isMobile
                  ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      image,
                      const SizedBox(height: 24),
                      title,
                      const SizedBox(height: 12),
                      subtitle,
                      const SizedBox(height: 20),
                      ctas,
                      const SizedBox(height: 20),
                      highlights,
                    ],
                  )
                  : Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            title,
                            const SizedBox(height: 12),
                            subtitle,
                            const SizedBox(height: 20),
                            ctas,
                            const SizedBox(height: 20),
                            highlights,
                          ],
                        ),
                      ),
                      const SizedBox(width: 48),
                      Flexible(child: image),
                    ],
                  ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.check_circle, size: 18, color: theme.colorScheme.secondary),
        const SizedBox(width: 6),
        Text(text, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
