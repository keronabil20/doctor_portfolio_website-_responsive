import 'package:flutter/material.dart';

class Section extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? background;
  final Duration delay;
  final double maxWidth;

  const Section({
    super.key,
    required this.child,
    this.padding,
    this.background,
    this.delay = const Duration(milliseconds: 0),
    this.maxWidth = double.infinity,
  });

  @override
  State<Section> createState() => _SectionState();
}

class _SectionState extends State<Section> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);

    // Use a safer way to trigger animation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Future.delayed(widget.delay, () {
          if (mounted) {
            _controller.forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontal =
        width < 600
            ? 16.0
            : width < 900
            ? 20.0
            : 24.0;
    final vertical = width < 600 ? 48.0 : 80.0;

    final padding =
        widget.padding ??
        EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);

    // Make content take full width
    final content = SizedBox(
      width: double.infinity,
      child: widget.child,
    );

    final decorated =
        widget.background == null
            ? content
            : Container(
              width: double.infinity,
              color: widget.background,
              child: Padding(
                padding: padding,
                child: widget.child,
              ),
            );

    return widget.background == null
        ? Padding(
          padding: padding,
          child: FadeTransition(opacity: _fade, child: content),
        )
        : FadeTransition(opacity: _fade, child: decorated);
  }
}
