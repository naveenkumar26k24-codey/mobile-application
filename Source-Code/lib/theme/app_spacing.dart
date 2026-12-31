import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const xSmall = 4.0;
  static const small = 8.0;
  static const medium = 12.0;
  static const large = 16.0;
  static const xLarge = 20.0;
  static const xxLarge = 24.0;

  static const pageInsets = EdgeInsets.fromLTRB(
    xLarge,
    large,
    xLarge,
    xxLarge,
  );
}
