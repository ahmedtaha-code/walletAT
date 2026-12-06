import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/theme/theme_dark_light_mode.dart';

class ProviderFile with ChangeNotifier {
  //-------------------------(Dark Mode)
  bool? darkLightSwitch;
  ThemeData themedata = lightMode;
  ThemeData get reciveTheme => themedata;
  void darkLightMode(bool value) {
    darkLightSwitch = value;
    if (darkLightSwitch == false) {
      themedata = lightMode;
    } else {
      themedata = darkMode;
    }
    notifyListeners();
  }

  //-------------------------(blur Amount)

  bool? blurSwitch;
  double blurNum = 0;
  double get blurRecive => blurNum;
  void blurHide(bool val) {
    blurSwitch = val;
    if (blurSwitch == false) {
      blurNum = 0;
    } else {
      blurNum = 4.0;
    }
    notifyListeners();
  }

  //-------------------------(FingerPrint)
  Future<bool> biometricBool(BuildContext context) async {
    bool success = false;
    // ···
    final LocalAuthentication auth = LocalAuthentication();
    // ···
    try {
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      if (!canAuthenticate) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Device does not support Biometrics")),
          );
        }
        success = false;
      }

      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to show account balance',
        biometricOnly: true,
      );

      if (didAuthenticate && context.mounted) {
        success = true;
        //return true;
      }
    } on LocalAuthException catch (e) {
      if (context.mounted) {
        String txtM = "${e.code}";
        IconData icon = Icons.fingerprint;
        int wait = 2;
        if (e.code == LocalAuthExceptionCode.userCanceled) {
          txtM = "Cancel Biometric ❌";
          wait = 1;
        } else if (e.code == LocalAuthExceptionCode.noBiometricsEnrolled) {
          txtM =
              "Too many failed attempts. Biometric authentication is temporarily locked. Please try again later 😒";
          wait = 5;
        } else if (e.code == LocalAuthExceptionCode.temporaryLockout) {
          txtM =
              "Biometric authentication is temporarily locked due to too many failed attempts. Please try again later ⌛";
          wait = 5;
        }
        messengerBar(context, txtM, icon, wait);
      }
    }
    notifyListeners();
    return success;
  }

  //-------------------------(Location)
  bool? gps;
  void location(bool val) {
    gps = val;
    notifyListeners();
  }

  Color color = Colors.red;
  String txtMap = "GPS,Wifi (Off)";
  String titleAlert = "Wi-Fi Disabled Or Location Services Disabled";
  String messageAlert =
      "Please enable Wi-Fi or mobile data and enable location services (GPS) to use this feature. ";
  IconData iconMap = Icons.location_off_rounded; //location_on
  VoidCallback? methodF;

  void updateState(
    Color newColor,
    String newtxtMap,
    String newTitleAlert,
    String newMessageAlert,
    IconData newIconMap,
    VoidCallback newMethodF,
  ) {
    color = newColor;
    txtMap = newtxtMap;
    titleAlert = newTitleAlert;
    iconMap = newIconMap;
    methodF = newMethodF;
    messageAlert = newMessageAlert;
    notifyListeners();
  }

  Future massageAlert(BuildContext context, String txt) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(txt),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Ok"),
            ),
          ],
        );
      },
    );
  }
}
