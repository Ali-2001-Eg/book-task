part of 'theme.dart';

mixin AppThemeData on ThemeData {
  static ThemeData light(BuildContext context) => ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: Colors.white,
      error: Colors.red,

      onPrimary: const Color.fromRGBO(27, 22, 94, 1),
      onSecondary: const Color.fromRGBO(22, 82, 166, 1),
      onSurface: Colors.black,
      onError: Colors.white,
      outlineVariant: Colors.blueAccent,
      onInverseSurface: Colors.grey[200],
    ),
    scaffoldBackgroundColor:
        Colors.white, // Transparent to show global gradient
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent, // Transparent to show gradient

      titleTextStyle: AppTextTheme.headlineLarge,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.teal,
      selectionColor: Colors.teal,
      selectionHandleColor: Colors.teal,
    ),
    fontFamily: 'Poppins',
    textTheme:
        TextTheme(
          bodyLarge: AppTextTheme.bodyLarge,
          bodyMedium: AppTextTheme.bodyMedium,
          bodySmall: AppTextTheme.bodySmall,
          labelLarge: AppTextTheme.labelLarge,
          labelMedium: AppTextTheme.labelMedium,
          labelSmall: AppTextTheme.labelSmall,
          titleLarge: AppTextTheme.titleLarge,
          titleMedium: AppTextTheme.titleMedium,
          titleSmall: AppTextTheme.titleSmall,
          displayLarge: AppTextTheme.displayLarge,
          displayMedium: AppTextTheme.displayMedium,
          displaySmall: AppTextTheme.displaySmall,
          headlineLarge: AppTextTheme.headlineLarge,
          headlineMedium: AppTextTheme.headlineMedium,
          headlineSmall: AppTextTheme.headlineSmall,
        )..apply(
          bodyColor: Colors.black,
          displayColor: Colors.black,
          fontFamilyFallback: ['Arial', 'sans-serif'],
          fontFamily: 'Poppins',
        ),

    inputDecorationTheme: InputDecorationTheme(
      errorStyle: AppTextTheme.bodyMedium.copyWith(
        color: Colors.red,
        fontSize: 20.sp,
      ),
    ),
    // textSelectionTheme: ,
    iconTheme: const IconThemeData(color: Colors.white),
  );
}
