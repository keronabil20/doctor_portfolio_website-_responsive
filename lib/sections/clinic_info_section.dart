import 'package:flutter/material.dart';

class ClinicInfoSection extends StatelessWidget {
  const ClinicInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          Text(
                  'OUR FACILITY',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    letterSpacing: 2,
                    color: const Color(0xFFFFD700),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Luxury Medical Center',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 24),
                Text(
                  'Experience healthcare in our state-of-the-art facility designed for comfort, privacy, and excellence.',
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),
        ],
      ),
    );
  }
}
