import 'package:flutter/material.dart';

class NyaaSpace {
  const NyaaSpace._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 72;
  static const double gutter = 56;
}

class NyaaRadii {
  const NyaaRadii._();

  static const double xs = 10;
  static const double sm = 14;
  static const double md = 20;
  static const double lg = 28;
  static const double xl = 36;
  static const double pill = 999;

  static const BorderRadius rXs = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius rSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius rMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius rLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius rXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius rPill = BorderRadius.all(Radius.circular(pill));
}

class NyaaMotion {
  const NyaaMotion._();

  static const Duration instant = Duration(milliseconds: 90);
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration base = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 620);
  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Cubic(0.2, 0, 0, 1);
}

enum NyaaDepth { background, content, raised, floating, overlay }

extension NyaaDepthGeometry on NyaaDepth {
  double get elevation => switch (this) {
    NyaaDepth.background => 0,
    NyaaDepth.content => 2,
    NyaaDepth.raised => 8,
    NyaaDepth.floating => 20,
    NyaaDepth.overlay => 32,
  };

  double get shadowScale => switch (this) {
    NyaaDepth.background => 0,
    NyaaDepth.content => 0.7,
    NyaaDepth.raised => 1,
    NyaaDepth.floating => 1.5,
    NyaaDepth.overlay => 1.9,
  };
}

class NyaaMediaRatio {
  const NyaaMediaRatio._();

  static const double poster = 2 / 3;
  static const double backdrop = 16 / 9;
  static const double thumbnail = 16 / 9;
  static const double webtoonPage = 0.66;
}

class NyaaBreakpoints {
  const NyaaBreakpoints._();

  static const double navigationRail = 600;
  static const double pagePadding = 840;
  static const double expandedRail = 1200;
}
