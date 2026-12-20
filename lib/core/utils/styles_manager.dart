import 'package:flutter/material.dart';
import 'package:notes/core/utils/color_manager.dart';

abstract class StyleManager {
  static const title = TextStyle(
    color: ColorManager.white,
    fontSize: 34,
    fontWeight: FontWeight.w300,
  );

  static const titleHint = TextStyle(
    color: ColorManager.hintColor,
    fontSize: 34,
    fontWeight: FontWeight.w300,
  );

  static const body = TextStyle(color: ColorManager.white, fontSize: 18);

  static const bodyHint = TextStyle(
    color: ColorManager.hintColor,
    fontSize: 18,
  );
}
