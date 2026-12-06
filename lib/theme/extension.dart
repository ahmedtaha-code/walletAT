import 'package:flutter/material.dart';

extension WalletTheme on BuildContext {
  TextStyle? get exbodySmall => Theme.of(this).textTheme.bodySmall; //
  TextStyle? get exbodyMedium => Theme.of(this).textTheme.bodyMedium; //
  TextStyle? get etitleSmall => Theme.of(this).textTheme.titleSmall; //
  TextStyle? get ebodyLarge => Theme.of(this).textTheme.bodyLarge; //
  TextStyle? get exlabelLarge => Theme.of(this).textTheme.labelLarge; //
  TextStyle? get exdisplaySmall => Theme.of(this).textTheme.displaySmall; //
  TextStyle? get exdisplayLarge => Theme.of(this).textTheme.displayLarge; //
  TextStyle? get extitleMedium => Theme.of(this).textTheme.titleMedium;
  TextStyle? get exdisplayMedium => Theme.of(this).textTheme.displayMedium;
  TextStyle? get exlabelMedium => Theme.of(this).textTheme.labelMedium;
  TextStyle? get exlabelSmall => Theme.of(this).textTheme.labelSmall;
  TextStyle? get exheadlineSmall => Theme.of(this).textTheme.headlineSmall;
  //======================
  TextStyle? get exheadlineLarge => Theme.of(this).textTheme.headlineLarge;
  Color get outlineIcons => Theme.of(this).colorScheme.outline; //-----Icons sec
  Color get exerror => Theme.of(this).colorScheme.error; //-----Icons sec
  Color get exsurfaceContainer =>
      Theme.of(this).colorScheme.surfaceContainer; //-----Icons sec
  Color get exsecondary =>
      Theme.of(this).colorScheme.secondary; //-----Icons sec
  Color get exonSecondary =>
      Theme.of(this).colorScheme.onSecondary; //-----Icons sec
  Color get exshadow => Theme.of(this).colorScheme.shadow; //-----Icons sec
  Color get exsurface => Theme.of(this).colorScheme.surface; //-----Icons sec
  Color get exonSurface =>
      Theme.of(this).colorScheme.onSurface; //-----Icons sec
  Color get exprimaryFixed =>
      Theme.of(this).colorScheme.primaryFixed; //-----Icons sec
  //----
  Color get exonPrimary =>
      Theme.of(this).colorScheme.onPrimary; //-----Icons sec
  Color get exonPrimaryFixed =>
      Theme.of(this).colorScheme.onPrimaryFixed; //-----Icons sec
  //------------------------------------------------------- (Container)
  Color get exprimaryContainer =>
      Theme.of(this).colorScheme.primaryContainer; //-----Container sec
  Color get exonPrimaryContainer =>
      Theme.of(this).colorScheme.onPrimaryContainer; //-----Container sec
  Color get exsecondaryContainer =>
      Theme.of(this).colorScheme.secondaryContainer; //-----color txt sec
  Color get exonSecondaryContainer =>
      Theme.of(this).colorScheme.onSecondaryContainer; //-----color txt sec
  Color get extertiary =>
      Theme.of(this).colorScheme.tertiary; //----- Border bug color txt sec
  Color get exonTertiary =>
      Theme.of(this).colorScheme.onTertiary; //----- Border bug color txt sec
  Color get exsurfaceTint =>
      Theme.of(this).colorScheme.surfaceTint; //----- Border bug color txt sec
}
