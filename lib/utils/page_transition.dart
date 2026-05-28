import 'package:flutter/material.dart';

Route<T> buildSlideRoute<T>({
  required Widget page,
  AxisDirection direction = AxisDirection.left,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 550),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final begin = _getBeginOffset(direction);
      const end = Offset.zero;

      final tween = Tween<Offset>(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: Curves.easeInOutCubic));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

Offset _getBeginOffset(AxisDirection direction) {
  switch (direction) {
    case AxisDirection.up:
      return const Offset(0, 1);
    case AxisDirection.down:
      return const Offset(0, -1);
    case AxisDirection.left:
      return const Offset(1, 0);
    case AxisDirection.right:
      return const Offset(-1, 0);
  }
}
