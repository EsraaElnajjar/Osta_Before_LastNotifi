import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class ThemeManager {
  static ThemeData theme = ThemeData(
    fontFamily: "Almarai",
    scaffoldBackgroundColor: ColorManager.white,
    iconTheme: IconThemeData(size: 24),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.all(0))),
    ),
    inputDecorationTheme: InputDecorationTheme(
      constraints: BoxConstraints(maxHeight: 40, minHeight: 40),
      hintStyle: FontManager.s12w400(color: ColorManager.textHint2),
      isDense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.inputText),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: ColorManager.inputText),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.inputText),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: FontManager.s12w700(color: ColorManager.textHint2),
      ),
    ),
    cardTheme: CardThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(ColorManager.primary),
        shape: WidgetStatePropertyAll(
          ContinuousRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ColorManager.white,
      shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(15)),
    ),
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
  );
  static ThemeData light = ThemeData.light();
  static ThemeData dark = ThemeData.dark();
}
