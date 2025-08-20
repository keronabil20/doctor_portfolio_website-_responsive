import 'package:flutter/material.dart';

class DoctorProfileSection extends StatelessWidget {
  const DoctorProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

    final titleStyle = theme.textTheme.displayLarge;
    final subtitleStyle = theme.textTheme.labelLarge?.copyWith(
      letterSpacing: 2,
      color: theme.colorScheme.secondary,
      fontWeight: FontWeight.w700,
    );

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.colorScheme.surfaceContainerHighest,
            theme.colorScheme.surface,
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
          child:
              isMobile
                  ? _buildColumnLayout(titleStyle, subtitleStyle, theme)
                  : _buildRowLayout(titleStyle, subtitleStyle, theme),
        ),
      ),
    );
  }

  Widget _buildRowLayout(
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    ThemeData theme,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Photo
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/images/doctor.png'),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          theme.colorScheme.onSurface.withValues(alpha: 0.35),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 40),
        // Text
        Expanded(
          flex: 6,
          child: _buildTextContent(titleStyle, subtitleStyle, theme),
        ),
      ],
    );
  }

  Widget _buildColumnLayout(
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    ThemeData theme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.asset(
              'assets/images/doctor.png',
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 24),
        _buildTextContent(titleStyle, subtitleStyle, theme),
      ],
    );
  }

  Widget _buildTextContent(
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    ThemeData theme,
  ) {
    final onSurface = theme.colorScheme.onSurface;

    Widget chip(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      margin: const EdgeInsets.only(right: 8, bottom: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.secondary.withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelMedium?.copyWith(color: onSurface),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('MEDICAL DIRECTOR', style: subtitleStyle),
        const SizedBox(height: 12),
        Text('Meet Dr. Olivia Sterling', style: titleStyle),
        const SizedBox(height: 16),
        Text(
          'Triple-board certified with 15+ years in cardiovascular and internal medicine. Passionate about precision diagnostics, preventive care and patient education.',
          style: theme.textTheme.bodyLarge?.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 20),
        Wrap(
          children: [
            chip('MD, FACC, FACP'),
            chip('Harvard Medical School'),
            chip('15+ Years Experience'),
            chip('English • Arabic • French'),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Icon(
              Icons.check_circle,
              color: theme.colorScheme.secondary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Personalized concierge care with same‑day appointments',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.check_circle,
              color: theme.colorScheme.secondary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Advanced imaging and diagnostics on‑site',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_today),
              label: const Text('Book a Consultation'),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Download CV'),
            ),
          ],
        ),
      ],
    );
  }
}
