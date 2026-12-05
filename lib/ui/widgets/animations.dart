import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Durasi standar animasi di seluruh aplikasi
const Duration kAnimDuration = Duration(milliseconds: 300);

/// Curve standar animasi
const Curve kAnimCurve = Curves.easeInOutCubic;

/// Page route dengan animasi fade + slide
class PageTransition {
  static Route<T> fade<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: kAnimDuration,
    );
  }

  static Route<T> slideFromRight<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end);
        final offsetAnimation = animation.drive(tween);
        return SlideTransition(position: offsetAnimation, child: child);
      },
      transitionDuration: kAnimDuration,
    );
  }
}

/// Widget untuk menampilkan konten dengan animasi fade-in
class FadeInContent extends StatelessWidget {
  final Widget child;
  final Duration duration;

  const FadeInContent({super.key, required this.child, this.duration = kAnimDuration});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: 1.0,
      duration: duration,
      curve: kAnimCurve,
      child: child,
    );
  }
}

/// Widget shimmer placeholder untuk loading state
class ShimmerPlaceholder extends StatelessWidget {
  final double height;
  final double width;
  final BorderRadius borderRadius;

  const ShimmerPlaceholder({
    super.key,
    this.height = 16,
    this.width = double.infinity,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: borderRadius,
      ),
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(AppColors.primary),
        ),
      ),
    );
  }
}

