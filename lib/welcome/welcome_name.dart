import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/theme/extension.dart';
import 'package:wallet/welcome/welcome_currency.dart';

class WelcomeName extends StatefulWidget {
  const WelcomeName({super.key});

  @override
  State<WelcomeName> createState() => _WelcomeNameState();
}

class _WelcomeNameState extends State<WelcomeName> {
  late TextEditingController nameFrist;
  bool nextButton = true;
  @override
  void initState() {
    super.initState();
    nameFrist = TextEditingController();
  }

  @override
  void dispose() {
    nameFrist.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            welcomeTitle("Add Account", "Choose a name for your account."),
            TextField(
              controller: nameFrist,
              onChanged: (value) {
                setState(() {
                  nextButton = value.trim().isEmpty;
                });
              },
              contextMenuBuilder: (context, editableTextState) {
                final List<ContextMenuButtonItem> buttonItems =
                    editableTextState.contextMenuButtonItems;
                buttonItems.removeWhere(
                  (item) =>
                      item.type != ContextMenuButtonType.copy &&
                      item.type != ContextMenuButtonType.cut &&
                      item.type != ContextMenuButtonType.paste,
                );
                return AdaptiveTextSelectionToolbar.buttonItems(
                  anchors: editableTextState.contextMenuAnchors,
                  buttonItems: buttonItems,
                );
              },
              keyboardType: TextInputType.text,
              style: context.etitleSmall, // style: context.etitleSmall,
              maxLength: 30,
              decoration: const InputDecoration(hintText: "Wallet's Name"),
            ),
            welcomeButton(nextButton, "Next", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      WelcomeCurrency(nameAccount: nameFrist.text),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
