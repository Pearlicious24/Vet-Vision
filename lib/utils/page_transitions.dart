import 'package:flutter/material.dart';

/// A slide + fade page route used to move between the Login and
/// Register screens, so switching "forms" feels like a single
/// continuous transition instead of an abrupt screen swap.
class SlideFadeRoute<T> extends PageRouteBuilder<T> {
  SlideFadeRoute({required this.page, this.fromRight = true})
      : super(
          transitionDuration: const Duration(milliseconds: 420),
          reverseTransitionDuration: const Duration(milliseconds: 320),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved =
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
            final offsetTween = Tween<Offset>(
              begin: Offset(fromRight ? 0.12 : -0.12, 0),
              end: Offset.zero,
            );
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: offsetTween.animate(curved),
                child: child,
              ),
            );
          },
        );

  final Widget page;
  final bool fromRight;
}