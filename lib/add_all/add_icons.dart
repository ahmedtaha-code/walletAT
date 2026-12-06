import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';

class AddIcons extends StatefulWidget {
  final int selectedColor;
  const AddIcons(this.selectedColor, {super.key});

  @override
  State<AddIcons> createState() => _AddIconsState();
}

class _AddIconsState extends State<AddIcons> {
  int selectedIndex = 0;
  bool isSelected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, paymentIcons[selectedIndex]);
            },
            child: const Text(
              "Save Icon",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 40,
            mainAxisSpacing: 40,
          ),
          itemCount: paymentIcons.length,
          itemBuilder: (context, index) {
            index == selectedIndex ? isSelected = true : isSelected = false;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? Color(widget.selectedColor)
                      : const Color(0xFF2C2C35),
                ),
                child: Icon(
                  paymentIcons[index],
                  color: isSelected
                      ? const Color(0xffffffff)
                      : const Color(0xFFBDBDBD),
                  size: 28,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
