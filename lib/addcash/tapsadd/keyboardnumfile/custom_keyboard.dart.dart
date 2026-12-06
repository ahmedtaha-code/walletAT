import 'package:flutter/material.dart';

class CustomKeyboard extends StatelessWidget {
  final Function(String) onKeyboardTap;
  final VoidCallback onLeftButtonTap;
  final VoidCallback onRightButtonTap;

  const CustomKeyboard({
    super.key,
    required this.onKeyboardTap,
    required this.onLeftButtonTap,
    required this.onRightButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: Color(0xffBDBDBD), //---?

        boxShadow: [
          const BoxShadow(
            color: Colors.black,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        childAspectRatio: 1.5,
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
            color: const Color(0xffF44336),
            onTap: onLeftButtonTap,
          ),
          _buildKeyButton('0'),
          _buildIconButton(
            value: "⇤", // "\u{232B}", //←//⌫ //⇤
            color: const Color(0xFF2196F3),
            onTap: onRightButtonTap,
          ),
        ],
      ),
    );
  }

  Widget _buildKeyButton(String value) {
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
