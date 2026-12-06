import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/keyboard_add_account.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/homepage.dart';
import 'package:wallet/theme/extension.dart';

class WelcomeAmount extends StatefulWidget {
  final String nameAccountSave;
  final String currencySave;
  final String countrySave;
  const WelcomeAmount({
    super.key,
    required this.nameAccountSave,
    required this.currencySave,
    required this.countrySave,
  });

  @override
  State<WelcomeAmount> createState() => _WelcomeAmountState();
}

class _WelcomeAmountState extends State<WelcomeAmount> {
  late TextEditingController textEditingController;
  double? initialAmount;
  bool saveAll = true;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  Future<void> saveData() async {
    List oldData = await getData();
    Map setting = await getSetting();
    Map<String, dynamic> dataAccount =
        //
        {
          "Currency": widget.currencySave,
          "Country": widget.countrySave,
          "Account": [
            {
              "id":
                  "cash_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
              "Name_Account": widget.nameAccountSave,
              "Bank_Num": -1,
              "Color_Sub": colorMap[0]["colors"],
              "Icon_Sub": paymentIcons[0].codePoint,
              "Amount": initialAmount,
              "transactions": [],
            },
          ],
        };
    oldData.add(dataAccount);
    await setData(oldData);
    setting["welcomeFirstTime"] = true;
    await setSetting(setting);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            welcomeTitle(
              "Initial Amount",
              "How much money do you have in your cash wallet?",
            ), //--------------------------
            TextField(
              controller: textEditingController,
              readOnly: true,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Amount Only Number",
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10, left: 20),
                  child: Text(widget.currencySave),
                ),
              ),
              style: context.etitleSmall,
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => KeyboardAddAccount(
                      nameTitle: "Initial Amount",
                      numOperation: 1,
                      disableRecordIcon: false,
                      formatnum: true,
                      numBack: textEditingController.text,
                    ),
                  ),
                );
                if (result != null) {
                  textEditingController.text = result.toString();
                  initialAmount =
                      double.tryParse(textEditingController.text) ?? 0;
                  if (initialAmount! > 0) {
                    saveAll = false;
                  }
                  setState(() {});
                }
              },
            ),
            welcomeButton(saveAll, "Save", () async {
              await saveData();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              }
            }),
          ],
        ),
      ),
    );
  }
}
