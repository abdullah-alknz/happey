import 'dart:ui';
import 'package:flutter/material.dart';

class GlassContainer1 extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blur;
 // final double height ;

  const GlassContainer1({
    super.key,
    required this.child,
    this.borderRadius = 40,
    this.blur = 15,
    // required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blur,
          sigmaY: blur,
        ),
        child: Container(
         // height: height,
          width: MediaQuery.of(context).size.width*0.9,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.18),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}