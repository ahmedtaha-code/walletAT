import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/keyboard_add_account.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/theme/extension.dart';

class Addgoal extends StatefulWidget {
  final Map? goalDataEdit;
  const Addgoal({super.key, this.goalDataEdit});

  @override
  State<Addgoal> createState() => _AddgoalState();
}

class _AddgoalState extends State<Addgoal> {
  bool saveButton = true;
  int? selectedColorValue;
  Map? setting;
  late TextEditingController nameGoalTextField;
  late TextEditingController amountGoalTextField;
  late TextEditingController targetdateTextField;
  late DateTime dateNowNew;

  void addAndEditGoal() {
    if (widget.goalDataEdit != null) {
      saveButton = false;
      //-name
      nameGoalTextField.text = widget.goalDataEdit!["nameGoal"];
      //-Amount
      double convertAmountGoal = widget.goalDataEdit!["amountGoal"] % 1;
      if (convertAmountGoal == 0) {
        amountGoalTextField.text = widget.goalDataEdit!["amountGoal"]
            .toInt()
            .toString();
      } else {
        amountGoalTextField.text = widget.goalDataEdit!["amountGoal"]
            .toString();
      }

      //date
      dateNowNew = DateTime.parse(widget.goalDataEdit!["targetDate"]);
      targetdateTextField.text = dateWidget(dateNowNew);
      //-color
      selectedColorValue = widget.goalDataEdit!["colorGoal"];
    } else {
      DateTime now = DateTime.now();
      dateNowNew = DateTime(
        now.year,
        now.month + 1,
        now.day,
        now.hour,
        now.minute,
        now.second,
        now.millisecond,
        now.microsecond,
      );
      selectedColorValue =
          colorMap[Random().nextInt(
            colorMap.length,
          )]["colors"]; //colorMap[0]["colors"]
      targetdateTextField.text = dateWidget(dateNowNew);
    }
  }

  @override
  void initState() {
    nameGoalTextField = TextEditingController();
    amountGoalTextField = TextEditingController();
    targetdateTextField = TextEditingController();
    addAndEditGoal();
    super.initState();
  }

  @override
  void dispose() {
    nameGoalTextField.dispose();
    amountGoalTextField.dispose();
    targetdateTextField.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Goal"),
        actions: [
          ElevatedButton(
            onPressed:
                (saveButton ||
                    amountGoalTextField.text.isEmpty ||
                    amountGoalTextField.text == "0")
                ? null
                : () async {
                    String? massageTxT;
                    IconData? massageicon;
                    setting = await getSetting();
                    if (widget.goalDataEdit != null) {
                      for (var goalEdit in setting!["goal"]) {
                        if (goalEdit["idGoal"] ==
                            widget.goalDataEdit!["idGoal"]) {
                          goalEdit["nameGoal"] = nameGoalTextField.text;
                          goalEdit["amountGoal"] = double.parse(
                            (amountGoalTextField.text),
                          );
                          goalEdit["targetDate"] = dateNowNew.toIso8601String();
                          goalEdit["colorGoal"] = selectedColorValue;
                          break;
                        }
                      }
                      massageTxT = "Goal Edited successfully";
                      massageicon = Icons.edit;
                    } else {
                      setting!["goal"] ??= [];
                      (setting!["goal"] as List).add({
                        "idGoal":
                            "Goal_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
                        "nameGoal": nameGoalTextField.text,
                        "status": "ONGOING", //ACHIEVE
                        "amountGoal": double.parse((amountGoalTextField.text)),
                        "totalGoal": 0.0,
                        "targetDate": dateNowNew.toIso8601String(),
                        "doneAchieve": "",
                        "colorGoal": selectedColorValue,
                        "withdrawORdeposite": [],
                      });
                      massageTxT = "Goal Added successfully";
                      massageicon = Icons.track_changes;
                    }
                    await setSetting(setting!);
                    if (!context.mounted) return;
                    messengerBar(context, massageTxT, massageicon, 1);
                    Navigator.pop(context);
                  },
            child: const Text("Save"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            //======================================================================(Name)
            addAccountText(context, "Goal's Name", Icons.track_changes),
            TextField(
              onChanged: (value) {
                setState(() {
                  saveButton = value.trim().isEmpty;
                });
              },
              keyboardType: TextInputType.text,
              controller: nameGoalTextField,
              style: context.exbodyMedium,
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
              // maxLength: 30,
              decoration: const InputDecoration(hintText: "Goal's name"),
            ),
            const SizedBox(height: 10),
            //======================================================================(Amount)
            addAccountText(context, "Amount", Icons.payments),

            addAccountTextField(
              "Amount Only Number",
              () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => KeyboardAddAccount(
                      nameTitle: "Initial Amount",
                      numOperation: 1,
                      disableRecordIcon: false,
                      formatnum: true,
                      numBack: amountGoalTextField.text,
                    ),
                  ),
                );
                if (result != null) {
                  amountGoalTextField.text = result.toString();
                }
                setState(() {});
              },
              amountGoalTextField,
              context,
            ),
            const SizedBox(height: 10),
            //======================================================================(Target date)
            addAccountText(context, "Target date", Icons.event_outlined),
            TextField(
              controller: targetdateTextField,
              readOnly: true,
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: dateNowNew,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                  helpText: 'Date Goal',
                  initialEntryMode: DatePickerEntryMode.calendarOnly,
                );
                if (pickedDate != null) {
                  dateNowNew = pickedDate;
                  targetdateTextField.text = dateWidget(dateNowNew);
                }
                //showDatePicker
              },
            ),
            const SizedBox(height: 10),
            //======================================================================(Color)
            addAccountText(context, "Color", Icons.palette_outlined),
            SizedBox(
              child: ButtonTheme(
                alignedDropdown: true, //=== 180
                child: DropdownButtonFormField<int>(
                  isExpanded: true,
                  menuMaxHeight: 350, // scroll
                  initialValue: selectedColorValue,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.only(top: -40),
                  ),
                  items: colorMap.map((e) {
                    int colorValue = e["colors"];
                    return DropdownMenuItem<int>(
                      value: colorValue,
                      child: Container(
                        height: 30,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(colorValue),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    selectedColorValue = value;
                    setState(() {});
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
