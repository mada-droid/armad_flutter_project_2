import 'package:flutter/material.dart';

class WipeClipper extends CustomClipper<Rect> {
  final double progress;

  WipeClipper(this.progress);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * progress, size.height);
  }

  @override
  bool shouldReclip(WipeClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}