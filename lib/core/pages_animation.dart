import 'package:flutter/widgets.dart';

class PagesAnimation extends PageRouteBuilder {
  final Widget child;
  final Offset beginOffset;
  final Duration duration;
  final Curve curve;

  PagesAnimation({
    required this.child,
    this.beginOffset = const Offset(-1.0, 0.0),
    this.duration = const Duration(milliseconds: 600),
    this.curve = Curves.easeIn,
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           final tween = Tween(
             begin: beginOffset,
             end: Offset.zero,
           ).chain(CurveTween(curve: curve));

           return SlideTransition(
             position: animation.drive(tween),
             child: child,
           );
         },
       );
}
