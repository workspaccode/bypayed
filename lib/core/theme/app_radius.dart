import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

  static const double sm   = 6;
  static const double md   = 8;
  static const double lg   = 12;
  static const double xl   = 16;
  static const double xl2  = 20;
  static const double full = 999;

  // BorderRadius جاهزة
  static const BorderRadius bSm   = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius bMd   = BorderRadius.all(Radius.circular(md));
  static const BorderRadius bLg   = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius bXl   = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius bXl2  = BorderRadius.all(Radius.circular(xl2));
  static const BorderRadius bFull = BorderRadius.all(Radius.circular(full));

  // Card nested radius (outer - padding)
  static BorderRadius nested(double outerRadius, double padding) =>
      BorderRadius.all(Radius.circular((outerRadius - padding).clamp(0, outerRadius)));

  // ── Backward-Compatible Aliases ──
  static const double tag = sm;
  static const double button = xl2; 
  static const double input = lg;   
  static const double card = xl2;   
  static const double heroCard = 28;
  static const double xxl = xl2;
  static const double xxxl = 28;
  static const double iconWrapper = md;
  static const double sheet = xl2;

  static const BorderRadius smAll = bSm;
  static const BorderRadius mdAll = bMd;
  static const BorderRadius lgAll = bLg;
  static const BorderRadius xlAll = bXl;
  static const BorderRadius xxlAll = bXl2;
  static const BorderRadius xxxlAll = BorderRadius.all(Radius.circular(28));
  static const BorderRadius fullAll = bFull;

  static const RoundedRectangleBorder smBorder = RoundedRectangleBorder(borderRadius: smAll);
  static const RoundedRectangleBorder mdBorder = RoundedRectangleBorder(borderRadius: mdAll);
  static const RoundedRectangleBorder lgBorder = RoundedRectangleBorder(borderRadius: lgAll);
  static const RoundedRectangleBorder xlBorder = RoundedRectangleBorder(borderRadius: xlAll);
  static const RoundedRectangleBorder xxlBorder = RoundedRectangleBorder(borderRadius: xxlAll);
  static const RoundedRectangleBorder xxxlBorder = RoundedRectangleBorder(borderRadius: xxxlAll);
  static const RoundedRectangleBorder fullBorder = RoundedRectangleBorder(borderRadius: fullAll);

  static const RoundedRectangleBorder sheetShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(sheet)),
  );
}
