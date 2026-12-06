import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/keyboardnumfile/calculator_helpers.dart.dart';
import 'package:wallet/theme/extension.dart';

class KeyboardAddAccount extends StatefulWidget {
  final int numOperation; //1 or -1
  final bool formatnum;
  final bool disableRecordIcon; //disable button
  final String nameTitle; // title name
  final String numBack;
  const KeyboardAddAccount({
    super.key,
    required this.numOperation,
    required this.formatnum,
    required this.disableRecordIcon,
    required this.nameTitle,
    required this.numBack,
  });

  @override
  State<KeyboardAddAccount> createState() => _KeyboardAddAccountState();
}

class _KeyboardAddAccountState extends State<KeyboardAddAccount> {
  late final ValueNotifier<String> textNotifier;
  double? resultNum;
  @override
  void initState() {
    textNotifier = ValueNotifier<String>(widget.numBack);
    super.initState();
  }

  @override
  void dispose() {
    textNotifier.dispose();
    super.dispose();
  }

  void onKeyboardTap(String value) {
    textNotifier.value = handleKeyboardTap(textNotifier.value, value);
  }

  void onLeftButtonTap() {
    textNotifier.value = handleLeftButtonTap(textNotifier.value);
  }

  void onRightButtonTap() {
    textNotifier.value = handleRightButtonTap(textNotifier.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.nameTitle)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Spacer(),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: textNotifier,
              builder: (context, value, child) {
                return FittedBox(
                  child: Text(
                    getFormattedText(
                      value,
                      widget.numOperation,
                      widget.formatnum,
                    ),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,

                      color: widget.numOperation < 0
                          ? const Color(0xFFFF0000)
                          : context.exsecondaryContainer,
                    ),
                  ),
                );
              },
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              Navigator.pop(context, textNotifier.value);
            },
            child: Container(
              color: const Color(0xFF2196F3),
              height: 80,
              width: MediaQuery.of(context).size.width,
              child: Icon(Icons.check, size: 80),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(1),
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              childAspectRatio: 1.5,
              mainAxisSpacing: 0,
              crossAxisSpacing: 0,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildKeyButton('1'),
                _buildKeyButton('2'),
                _buildKeyButton('3'),
                _buildKeyButton('4'),
                _buildKeyButton('5'),
                _buildKeyButton('6'),
                _buildKeyButton('7'),
                _buildKeyButton('8'),
                _buildKeyButton('9'),
                _buildIconButton(
                  value: ".",
                  onTap: widget.disableRecordIcon ? null : onLeftButtonTap,
                  color: widget.disableRecordIcon
                      ? const Color(0xFFBDBDBD)
                      : const Color(0xFFFF0000),
                ),
                _buildKeyButton('0'),
                _buildIconButton(
                  value: "⇤", // "\u{232B}", //←//⌫ //⇤
                  onTap: onRightButtonTap,
                  color: const Color(0xFF2196F3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyButton(String value) {
    //----
    return OutlinedButton(
      style: OutlinedButton.styleFrom(side: BorderSide.none),
      onPressed: () => onKeyboardTap(value),
      child: Text(value),
    );
  }

  Widget _buildIconButton({
    required String value,
    required VoidCallback? onTap,
    required Color color,
  }) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(side: BorderSide.none),
      onPressed: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [Text(value, style: TextStyle(color: color, fontSize: 50))],
      ),
    );
  }
}
