import 'package:flutter/material.dart';

abstract final class AppColors {
  // Status / Semantic Colors
  static const Color info = Color(0xFF4285F4);
  static const Color success = Color(0xFF38D462);
  static const Color warning = Color(0xFFFFCA30);
  static const Color error = Color(0xFFFF584A);

  // Surface & Background Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color card = Color(0xFFFFFFFF);

  // Typography Colors
  static const Color text = Color(0xFF202124);
  static const Color secondaryText = Color(0xFF5F6368);

  // Brand / Palette Colors
  static const Color color1 = Color(0xFF4285F4);
  static const Color color2 = Color(0xFF7FAEFC);
  static const Color color3 = Color(0xFF164DA8);
}

@immutable
class AppCustomColors extends ThemeExtension<AppCustomColors> {
  const AppCustomColors({
    required this.info,
    required this.success,
    required this.warning,
    required this.error,
    required this.secondaryText,
    required this.color1,
    required this.color2,
    required this.color3,
  });

  final Color info;
  final Color success;
  final Color warning;
  final Color error;
  final Color secondaryText;
  final Color color1;
  final Color color2;
  final Color color3;

  static const light = AppCustomColors(
    info: AppColors.info,
    success: AppColors.success,
    warning: AppColors.warning,
    error: AppColors.error,
    secondaryText: AppColors.secondaryText,
    color1: AppColors.color1,
    color2: AppColors.color2,
    color3: AppColors.color3,
  );

  @override
  AppCustomColors copyWith({
    Color? info,
    Color? success,
    Color? warning,
    Color? error,
    Color? secondaryText,
    Color? color1,
    Color? color2,
    Color? color3,
  }) {
    return AppCustomColors(
      info: info ?? this.info,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      secondaryText: secondaryText ?? this.secondaryText,
      color1: color1 ?? this.color1,
      color2: color2 ?? this.color2,
      color3: color3 ?? this.color3,
    );
  }

  @override
  AppCustomColors lerp(ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) return this;
    return AppCustomColors(
      info: Color.lerp(info, other.info, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      color1: Color.lerp(color1, other.color1, t)!,
      color2: Color.lerp(color2, other.color2, t)!,
      color3: Color.lerp(color3, other.color3, t)!,
    );
  }
}

abstract final class AppTheme {
  static const double cardRadius = 6.0;
  static const double dialogRadius = 8.0;
  static const double sheetRadius = 12.0;
  static const double cardElevation = 4.0;

  static const Color borderColor = Colors.black26;
  static const Color shadowColor = Colors.black26;

  static const BorderSide thinBorderSide = BorderSide(
    color: borderColor,
    width: 1,
  );

  static final Border thinBorder = Border.fromBorderSide(thinBorderSide);

  static const List<BoxShadow> thinShadow = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static RoundedRectangleBorder cardShape({
    double radius = cardRadius,
    BorderSide side = thinBorderSide,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: side,
    );
  }

  static BoxDecoration cardDecoration({
    Color color = AppColors.card,
    double radius = cardRadius,
    BoxBorder? border,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: border ?? thinBorder,
      boxShadow: thinShadow,
    );
  }

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.color1,
      onPrimary: Colors.white,
      primaryContainer: AppColors.color2,
      onPrimaryContainer: AppColors.color3,
      secondary: AppColors.color2,
      onSecondary: AppColors.text,
      tertiary: AppColors.color3,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.card,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.secondaryText,
    );

    final baseTextTheme = ThemeData.light().textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    );

    final scaledTextTheme = baseTextTheme.copyWith(
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(
<<<<<<< HEAD
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
        height: 1.3,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
=======
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
        height: 1.3,
      ),
<<<<<<< HEAD
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        color: AppColors.text,
        height: 1.35,
      ),
      titleSmall: baseTextTheme.titleSmall?.copyWith(
=======
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
        height: 1.3,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.text,
        height: 1.35,
      ),
<<<<<<< HEAD
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 16.5,
=======
      titleSmall: baseTextTheme.titleSmall?.copyWith(
        fontSize: 15.5,
        fontWeight: FontWeight.w600,
        color: AppColors.text,
        height: 1.35,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        color: AppColors.text,
        height: 1.45,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
<<<<<<< HEAD
        fontSize: 15.5,
=======
        fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        color: AppColors.text,
        height: 1.45,
      ),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
<<<<<<< HEAD
        fontSize: 14.5,
=======
        fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        color: AppColors.secondaryText,
        height: 1.4,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
<<<<<<< HEAD
        fontSize: 15.5,
=======
        fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        fontWeight: FontWeight.w600,
        color: AppColors.text,
      ),
      labelMedium: baseTextTheme.labelMedium?.copyWith(
<<<<<<< HEAD
        fontSize: 14,
=======
        fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        fontWeight: FontWeight.w600,
        color: AppColors.secondaryText,
      ),
      labelSmall: baseTextTheme.labelSmall?.copyWith(
<<<<<<< HEAD
        fontSize: 13.5,
=======
        fontSize: 12,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        fontWeight: FontWeight.w500,
        color: AppColors.secondaryText,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.card,
      cardTheme: CardThemeData(
        color: AppColors.card,
        surfaceTintColor: Colors.transparent,
        elevation: cardElevation,
        shadowColor: shadowColor,
        shape: cardShape(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: cardElevation,
        shadowColor: shadowColor,
        shape: cardShape(radius: dialogRadius),
        titleTextStyle: const TextStyle(
<<<<<<< HEAD
          fontSize: 20,
=======
          fontSize: 18,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
        contentTextStyle: const TextStyle(
<<<<<<< HEAD
          fontSize: 15.5,
=======
          fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
          color: AppColors.secondaryText,
          height: 1.45,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: cardElevation,
        shadowColor: shadowColor,
        shape: cardShape(),
<<<<<<< HEAD
        textStyle: const TextStyle(fontSize: 15.5, color: AppColors.text),
=======
        textStyle: const TextStyle(fontSize: 14, color: AppColors.text),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.card,
        foregroundColor: AppColors.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
<<<<<<< HEAD
          fontSize: 22,
=======
          fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.card,
        selectedItemColor: AppColors.color1,
        unselectedItemColor: AppColors.secondaryText,
        selectedLabelStyle: TextStyle(
<<<<<<< HEAD
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 13),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        labelStyle: TextStyle(fontSize: 15.5, color: AppColors.secondaryText),
        hintStyle: TextStyle(fontSize: 15.5, color: AppColors.secondaryText),
        helperStyle: TextStyle(fontSize: 14, color: AppColors.secondaryText),
        errorStyle: TextStyle(fontSize: 14, color: AppColors.error),
      ),
      chipTheme: ChipThemeData(
        labelStyle: const TextStyle(
          fontSize: 14.5,
=======
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 12),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        labelStyle: TextStyle(fontSize: 14, color: AppColors.secondaryText),
        hintStyle: TextStyle(fontSize: 14, color: AppColors.secondaryText),
        helperStyle: TextStyle(fontSize: 12.5, color: AppColors.secondaryText),
        errorStyle: TextStyle(fontSize: 12.5, color: AppColors.error),
      ),
      chipTheme: ChipThemeData(
        labelStyle: const TextStyle(
          fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
          fontWeight: FontWeight.w500,
          color: AppColors.text,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),
      textTheme: scaledTextTheme,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.color1,
          foregroundColor: Colors.white,
          elevation: cardElevation,
          shadowColor: shadowColor,
          side: thinBorderSide,
          textStyle: const TextStyle(
<<<<<<< HEAD
            fontSize: 15.5,
=======
            fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.color1,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.color2.withValues(alpha: 0.6),
          disabledForegroundColor: Colors.white,
          textStyle: const TextStyle(
<<<<<<< HEAD
            fontSize: 15.5,
=======
            fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.color1,
          textStyle: const TextStyle(
<<<<<<< HEAD
            fontSize: 15.5,
=======
            fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w600,
          ),
          side: BorderSide(
            color: AppColors.secondaryText.withValues(alpha: 0.4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: const TextStyle(
<<<<<<< HEAD
            fontSize: 15.5,
=======
            fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppCustomColors.light,
      ],
    );
  }

  static final ButtonStyle softButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.card,
    foregroundColor: AppColors.text,
    disabledBackgroundColor: AppColors.background,
    disabledForegroundColor: AppColors.secondaryText.withValues(alpha: 0.5),
    elevation: cardElevation,
    shadowColor: shadowColor,
    side: thinBorderSide,
<<<<<<< HEAD
    textStyle: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600),
=======
    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(cardRadius),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
  );

  static final ButtonStyle softCompactButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.card,
    foregroundColor: AppColors.text,
    disabledBackgroundColor: AppColors.background,
    disabledForegroundColor: AppColors.secondaryText.withValues(alpha: 0.5),
    elevation: cardElevation,
    shadowColor: shadowColor,
    side: thinBorderSide,
<<<<<<< HEAD
    textStyle: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600),
=======
    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(cardRadius),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
  );
}
