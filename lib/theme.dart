import 'package:flutter/material.dart';

/// 앱 전체 색상 (남색 계열)
class AppColors {
  static const primary = Color(0xFF455A91); // 메인
  static const secondary = Color(0xFFE0E7F8); // 보조 (연한 남색)
  static const background = Color(0xFFF6F7F9); // 배경
  static const card = Color(0xFFFFFFFF); // 카드
  static const text = Color(0xFF17191F); // 텍스트
  static const subText = Color(0xFF6B7180); // 설명 글씨
  static const border = Color(0xFFE6E8EC); // 테두리, 구분선
  static const iconBox = Color(0xFFF0F2F5); // 아이콘 배경
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: AppColors.secondary,
    onPrimaryContainer: AppColors.primary,
    secondaryContainer: AppColors.secondary,
    onSecondaryContainer: AppColors.primary,
    surface: AppColors.card,
    onSurface: AppColors.text,
  );

  final rounded12 = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    dividerColor: AppColors.border,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.subText,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: rounded12,
        disabledBackgroundColor: AppColors.border,
        disabledForegroundColor: AppColors.subText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(shape: rounded12),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.card,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.card,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: const CardThemeData(
      color: AppColors.card,
      surfaceTintColor: Colors.transparent,
    ),
  );
}

/// 이름 동그라미: 세 글자 이상 한글 이름은 뒤 두 글자 (이서윤 → 서윤)
class PersonAvatar extends StatelessWidget {
  final String name;
  final bool isMe;
  final double size;

  const PersonAvatar({
    super.key,
    required this.name,
    this.isMe = false,
    this.size = 42,
  });

  static String initials(String name) {
    final chars = name.trim().characters.toList();
    if (chars.isEmpty) return '?';
    final isKorean = RegExp(r'^[가-힣]+$').hasMatch(name.trim());
    if (isKorean && chars.length >= 3) {
      return chars.sublist(chars.length - 2).join();
    }
    if (chars.length <= 2) return chars.join();
    return chars.sublist(0, 2).join().toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isMe ? AppColors.primary : AppColors.secondary,
      ),
      child: Text(
        initials(name),
        style: TextStyle(
          fontSize: size * 0.33,
          fontWeight: FontWeight.w500,
          color: isMe ? Colors.white : AppColors.primary,
        ),
      ),
    );
  }
}
