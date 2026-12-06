import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

//=================================================================================
//=================================(  Light Mode   )===============================
//=================================================================================
ThemeData lightMode = ThemeData(
  popupMenuTheme: PopupMenuThemeData(
    color: const Color(0xFFEEEEEE),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(width: 1, color: Color(0xffd3d3d3)),
    ),
  ),

  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF3F4F6),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFFFFFF),
    foregroundColor: Color(0xFF1E3A8A),
    surfaceTintColor: Color(0xFFFFFFFF),
    elevation: 0,
    // centerTitle: true,
    titleTextStyle: TextStyle(
      color: Color(0xFF1E3A8A),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Color(0xFF1E3A8A)),
  ),
  tabBarTheme: const TabBarThemeData(
    labelColor: Color(0xFF1E3A8A),
    unselectedLabelColor: Color(0xFF4B5563),
    indicatorColor: Color(0xFF10B981),
    labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    unselectedLabelStyle: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: const Color(0xFF1E3A8A),
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
  colorScheme: const ColorScheme.light(
    onPrimary: Color(0xFFe4e8ed),
    onPrimaryFixed: Color(0xFF9E9E9E),
    //profile
    onSurface: Color(0xFF000000), //=======================(Profile )
    primaryFixed: Color(0xFF9b85d7), //=======================(Profile )
    onTertiary: Color(0xffe6e6e6), //Dvider Budget
    tertiary: Color(0xffd3d3d3), //border Budget
    //========================================================
    surfaceTint: Color(0xff5d5d5d), //txt gry color
    //calcaulater
    secondaryContainer: Colors.black, //---- txt color
    //-------------------------------
    secondary: Colors.white, //---------------card
    onSecondary: Colors.white, //---------------card
    //-new
    shadow: Color(0xffd2d2d2),
    surface: Color(0xffbfbfbf),
    //=============
    surfaceContainer: Colors.grey, //------%100
    //--------------------------------------------------(Container)
    primaryContainer: Color(0xffe2e2e2), // Colors.white,
    onPrimaryContainer: Color(0xffececec),

    //----------------Container Goal , budget
    outline: Color(0xFF303044), //-----------------Icon sec
    //----------
    onSecondaryContainer: Color(0xFFF2ECF7), // Map , Camera , More
  ),
  cardTheme: CardThemeData(
    // أو CardTheme حسب إصدار Flutter
    color: const Color(0xffffffff),
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
      side: const BorderSide(
        width: 1,
        strokeAlign: 0,
        color: Color(0xffe6e6e6),
      ),
    ),
  ),
  canvasColor: const Color(0xFFd9d9db), //menu
  inputDecorationTheme: InputDecorationTheme(
    counterStyle: const TextStyle(color: Color(0xFF303044), fontSize: 12),
    hintStyle: const TextStyle(
      fontWeight: FontWeight.normal,
      color: Colors.grey,
    ),
    fillColor: const Color(0xffF8FBFD),
    filled: true,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFFD9D0EF), width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFFbea8f4), width: 2),
    ),
  ),

  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.grey,
    ),

    labelSmall: TextStyle(color: Color(0xFF303044), fontSize: 16),
    labelMedium: TextStyle(color: Color(0xFF303044), fontSize: 12),
    displayMedium: TextStyle(
      color: Color(0xFF303044),
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    displaySmall: TextStyle(
      fontSize: 16, //13
      fontWeight: FontWeight.bold,
      color: Color(0xff5C657F),
    ),
    bodySmall: TextStyle(
      color: Color(0xFF303044),
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
    bodyMedium: TextStyle(color: Color(0xFF303044), fontSize: 18),
    bodyLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 15,
      color: Color(0xFF424242),
    ),
    labelLarge: TextStyle(fontSize: 12, color: Color(0xFF616161)),
    //=================
    titleSmall: TextStyle(
      color: Color(0xFF303044),
      fontSize: 16,
    ), //--- DropdownMenuItem
    displayLarge: TextStyle(
      fontSize: 20,
      color: Color(0xFF303044),
      fontWeight: FontWeight.bold,
    ),
    titleMedium: TextStyle(
      color: Color(0xFF303044),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: TextStyle(color: Colors.grey, fontSize: 13),
  ),
  //---------------------button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6C4BC4),
      foregroundColor: const Color(0xffffffff),
      elevation: 0,
      iconSize: 18,
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  ),
  //-
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xf0000000),
      backgroundColor: const Color(0xffF8FBFD),
      overlayColor: const Color(0xFFc9c9ef),
      textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      shape: const RoundedRectangleBorder(side: BorderSide.none),
    ),
  ),
  //--------------------------------------------------------icons
  iconTheme: const IconThemeData(color: Colors.white),
  //============================================================SimpleDialog
  dialogTheme: const DialogThemeData(
    backgroundColor: Color(0xFFF5F5F5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
  ),

  //=========================================Dialgo Time
  cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
    textTheme: CupertinoTextThemeData(
      dateTimePickerTextStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
  ),

  datePickerTheme: DatePickerThemeData(
    backgroundColor: const Color(0xFFFFFFFF),
    dividerColor: const Color(0xFF9E9E9E),
    headerBackgroundColor: const Color(0xFF6C4BC4),
    headerForegroundColor: const Color(0xFFFFFFFF),
    todayBorder: BorderSide.none,
    yearStyle: const TextStyle(fontWeight: FontWeight.normal),
    weekdayStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 15,
      color: Color(0xff7a7a7a),
    ),
    dayStyle: const TextStyle(
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    dayForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFFFFFFFF);
      } else if (states.contains(WidgetState.disabled)) {
        return const Color(0xFF9E9E9E);
      }
      return const Color(0xf0000000);
    }),
    yearForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFFFFFFFF);
      }
      return const Color(0xf0000000);
    }),

    todayBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    todayForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xffffffff);
      }
      return const Color(0xf0000000);
    }),

    headerHeadlineStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 35,
    ),
    headerHelpStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),

    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    toggleButtonTextStyle: const TextStyle(color: Colors.black),

    cancelButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      foregroundColor: WidgetStateProperty.all(const Color(0xFF6C4BC4)),
    ),
    confirmButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      foregroundColor: WidgetStateProperty.all(const Color(0xFF6C4BC4)),
    ),
  ),
);
//=================================================================================
//=================================(  Dark Mode    )===============================
//=================================================================================

ThemeData darkMode = ThemeData(
  popupMenuTheme: PopupMenuThemeData(
    color: const Color(0xFF424242),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: const BorderSide(width: 1, color: Color(0xff2c2c2c)),
    ),
  ),
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0F172A),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1F2937),
    foregroundColor: Color(0xFFF3F4F6),
    surfaceTintColor: Color(0xFF1F2937),
    elevation: 0,
    titleTextStyle: TextStyle(
      color: Color(0xFFF3F4F6),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Color(0xFFF3F4F6)),
  ),
  //--------------تعديل --> tabBarTheme
  tabBarTheme: const TabBarThemeData(
    labelColor: Color(0xFF3B82F6),
    unselectedLabelColor: Color(0xFF9CA3AF),
    indicatorColor: Color(0xFF10B981),
    labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    unselectedLabelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: const Color(0xFF3B82F6),
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
  colorScheme: const ColorScheme.dark(
    onPrimary: Color(0xFF1B263B),
    onPrimaryFixed: Color(0xFF6C63FF),
    //profile
    onSurface: Color(0xFFFFFFFF),
    primaryFixed: Color(0xFF212121), //=======================(Profile )
    //-----------------------------
    onTertiary: Color(0xff191919), //Dvider Budget
    tertiary: Color(0xff2c2c2c), //border Budget
    //========================================================
    surfaceTint: Color(0xffa2a2a2), //txt gry color
    //calcaulater
    secondaryContainer: Colors.white, //---- txt color
    //-------------------------------
    secondary: Color(0xff24252A), //---------------card
    onSecondary: Color(0xff121212), //---(border)------------card
    //-new
    shadow: Color(0xff191919),
    surface: Color(0xff404040),
    //==========
    surfaceContainer: Colors.grey, //------%100
    //--------------------------------------------------(Container)
    primaryContainer: Color(0xff1B1C21), //----- main page
    onPrimaryContainer: Color(0xff24252A), //--- list continer
    outline: Color(0xFFCFCFCB),
    //-------------(add goal , budget)----Icon sec
    onSecondaryContainer: Color(0xff24252A), // Map , Camera , More
  ),
  cardTheme: CardThemeData(
    color: const Color(0xff24252A),
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
      side: const BorderSide(
        width: 1,
        strokeAlign: 0,
        color: Color(0xff121212),
      ),
    ),
  ),
  canvasColor: const Color(0xFF000000), //menu
  inputDecorationTheme: InputDecorationTheme(
    counterStyle: const TextStyle(color: Color(0xFFFFFFFF), fontSize: 12),
    hintStyle: const TextStyle(
      fontWeight: FontWeight.normal,
      color: Colors.grey,
    ),
    fillColor: const Color(0xFF13131A),
    filled: true,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFF303044), width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFFbea8f4), width: 2),
    ),
  ),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    labelSmall: TextStyle(
      color: Color(0xFFCFCFBB),
      // fontWeight: FontWeight.bold,
      fontSize: 16,
    ),
    labelMedium: TextStyle(color: Color(0xFFCFCFBB), fontSize: 12),

    displayMedium: TextStyle(
      color: Color(0xFFCFCFBB), //
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    displaySmall: TextStyle(
      fontSize: 16, //13
      fontWeight: FontWeight.bold,
      color: Color(0xffececec),
    ),

    bodySmall: TextStyle(
      color: Color(0xffffffff),
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
    bodyMedium: TextStyle(color: Colors.white, fontSize: 18),
    bodyLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 15,
      color: Colors.white,
    ),
    labelLarge: TextStyle(fontSize: 12, color: Color(0xFFE0E0E0)),
    //=================
    titleSmall: TextStyle(
      //----- TextField
      //textField
      color: Color(0xFFFFFFFF),
      fontSize: 16,
    ), //--- DropdownMenuItem
    displayLarge: TextStyle(
      fontSize: 20,
      color: Color(0xFFFFFFFF),
      fontWeight: FontWeight.bold,
    ),
    titleMedium: TextStyle(
      color: Color(0xFFFFFFFF),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: TextStyle(color: Colors.grey, fontSize: 13),
  ),
  //---------------------button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6C4BC4),
      foregroundColor: const Color(0xffffffff),
      elevation: 0,
      iconSize: 18,
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  ),
  //-
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xffffffff),
      backgroundColor: const Color(0xff1B1C21),
      overlayColor: const Color(0xFFc9c9ef),
      textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      shape: const RoundedRectangleBorder(side: BorderSide.none),
    ),
  ),
  //--------------------------------------------------------icons
  iconTheme: const IconThemeData(color: Colors.white),
  //============================================================SimpleDialog
  dialogTheme: const DialogThemeData(
    backgroundColor: Color(0xff393939), // Color(0xff393939),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
  ),
  //=========================================Dialgo Time
  cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
    textTheme: CupertinoTextThemeData(
      dateTimePickerTextStyle: TextStyle(color: Colors.white, fontSize: 25),
    ),
  ),

  datePickerTheme: DatePickerThemeData(
    backgroundColor: const Color(0xff24252A),

    dividerColor: const Color(0xff121212),
    headerBackgroundColor: const Color(0xFF6C4BC4),
    headerForegroundColor: const Color(0xffffffff),
    todayBorder: BorderSide.none,
    yearStyle: const TextStyle(fontWeight: FontWeight.normal),
    weekdayStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 15,
      color: Color(0xff7a7a7a),
    ),

    //=========================
    dayStyle: const TextStyle(
      fontWeight: FontWeight.normal,
      color: Colors.white,
    ),
    //=========================
    dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    dayForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xffffffff);
      } else if (states.contains(WidgetState.disabled)) {
        return const Color(0xFF9E9E9E);
      }
      return const Color(0xffffffff);
    }),
    yearForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xffffffff);
      }
      return const Color(0xffcccccc);
    }),

    todayBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF6C4BC4);
      }
      return null;
    }),
    todayForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xffffffff);
      }
      return const Color(0xffcccccc);
    }),

    headerHeadlineStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 35,
    ),
    headerHelpStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),

    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    toggleButtonTextStyle: const TextStyle(color: Color(0xffcccccc)),

    cancelButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      foregroundColor: WidgetStateProperty.all(const Color(0xFF6C4BC4)),
    ),
    confirmButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      foregroundColor: WidgetStateProperty.all(const Color(0xFF6C4BC4)),
    ),
  ),
);
