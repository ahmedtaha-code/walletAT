// import 'package:intl/intl.dart';

String getFormattedText(String textValue, int signMultiplier, bool formatnum) {
  if (textValue.isEmpty) {
    return signMultiplier < 0 ? '0' : '0';
  }

  List<String> parts = textValue.split('.');

  String integerPart;
  if (parts[0].isEmpty) {
    integerPart = '0';
  } else {
    if (formatnum) {
      integerPart = parts[0].replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]},',
      );
    } else {
      integerPart = parts[0];
    }
  }

  String formatted = parts.length > 1
      ? '$integerPart.${parts[1]}'
      : integerPart;

  if (formatted == '0' || double.tryParse(textValue) == 0.0) {
    return formatted;
  }
  return signMultiplier < 0 ? '-$formatted' : formatted;
}

String handleKeyboardTap(String currentText, String value) {
  if (currentText == '0' && value == '0') {
    return currentText;
  }

  if (currentText == '0' && value != '0') {
    return value;
  }

  List<String> parts = currentText.split('.');

  if (!currentText.contains('.') && parts[0].length >= 16) return currentText;
  if (currentText.contains('.')) {
    int decimalIndex = currentText.indexOf('.');
    if (currentText.length - decimalIndex - 1 >= 2) return currentText;
  }
  return currentText + value;
}

String handleLeftButtonTap(String currentText) {
  if (!currentText.contains('.')) {
    return currentText.isEmpty ? '' : '$currentText.';
  }
  return currentText;
}

String handleRightButtonTap(String currentText) {
  if (currentText.isNotEmpty) {
    return currentText.substring(0, currentText.length - 1);
  }
  return currentText;
}
