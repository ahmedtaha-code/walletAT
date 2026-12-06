import 'dart:math';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/keyboard_add_account.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/budget/checkbox_categories.dart';
import 'package:wallet/theme/extension.dart';

class AddBudget extends StatefulWidget {
  final String? idWallet;
  final Map? editBudget;
  const AddBudget({super.key, required this.idWallet, this.editBudget});

  @override
  State<AddBudget> createState() => _AddBudgetState();
}

class _AddBudgetState extends State<AddBudget> {
  bool saveButton = true;
  int? selectedColorValue;
  int count = 0;
  late TextEditingController nameBudgetTextField;
  late TextEditingController amountBudgetTextField;
  late TextEditingController amountBudgetCategoryTextField;
  @override
  void initState() {
    super.initState();
    nameBudgetTextField = TextEditingController();
    amountBudgetTextField = TextEditingController();
    amountBudgetCategoryTextField = TextEditingController();
    loaddata();
  }

  @override
  void dispose() {
    nameBudgetTextField.dispose();
    amountBudgetTextField.dispose();
    amountBudgetCategoryTextField.dispose();

    super.dispose();
  }

  bool loadingAccountAvailable = false;
  bool? allCategories;
  String walletName = "";
  List? data;
  Future<void> loaddata() async {
    data = await getData();
    if (data != null && data!.isNotEmpty) {
      for (var dat in data!) {
        dat["Account"];
        if (widget.idWallet != null) {
          for (var acc in dat["Account"]) {
            if (acc["id"] == widget.idWallet) {
              walletName = acc["Name_Account"];
              selectedId = acc["id"];
              loadingAccountAvailable = true;
              break;
            }
          }
        }
        if (loadingAccountAvailable) break;
      }
      if (widget.editBudget != null) {
        //-- Name
        nameBudgetTextField.text = widget.editBudget!["Name_Budget"];
        //--Amount
        double doubletointBudget = widget.editBudget!["Amount_Budget"] % 1;
        if (doubletointBudget == 0) {
          amountBudgetTextField.text = widget.editBudget!["Amount_Budget"]
              .toInt()
              .toString();
        } else {
          amountBudgetTextField.text = widget.editBudget!["Amount_Budget"]
              .toString();
        }

        //--Category
        resultCategories = widget.editBudget!["Category_Budget"];
        if (widget.editBudget!["check_All"] == true) {
          amountBudgetCategoryTextField.text = "All";
          allCategories = true;
        } else {
          allCategories = false;
          count = resultCategories.values
              .expand((element) => element["subcategories"])
              .length;
          amountBudgetCategoryTextField.text = "Items (${count.toString()})";
        }
        //--------Color
        selectedColorValue = widget.editBudget!["Color_Budget"];
        //--------Period
        selectedValue = widget.editBudget!["Period_Budget"];
      } else {
        selectedColorValue =
            colorMap[Random().nextInt(colorMap.length)]["colors"];
        selectedValue = "Monthly";
      }
      loadingAccountAvailable = true;
      // print(data);
    } else {
      loadingAccountAvailable = false;
    }
    setState(() {});
  }

  Map? moveBudget;
  bool moveAndDeleteBudget = false;
  Future<void> saveData() async {
    bool stoploopMain = false;
    bool stoploop1 = false;
    bool stoploop2 = false;
    for (var dat in data!) {
      for (var acc in dat["Account"]) {
        if (acc["id"] == selectedId) {
          if (widget.editBudget != null && selectedId == widget.idWallet) {
            for (var budgetEdit in acc["Budget"]) {
              if (budgetEdit["id_Budget"] == widget.editBudget!["id_Budget"]) {
                budgetEdit["Name_Budget"] = nameBudgetTextField.text;
                budgetEdit["Amount_Budget"] = double.tryParse(
                  amountBudgetTextField.text,
                );
                budgetEdit["Color_Budget"] = selectedColorValue;
                budgetEdit["Period_Budget"] = selectedValue;
                budgetEdit["check_All"] = allCategories;
                budgetEdit["Category_Budget"] = resultCategories;
                txtMessage = "Budget Edited";
                iconMassage = Icons.edit;
                stoploopMain = true;
                break;
              }
            }
          } else if (widget.editBudget != null &&
              selectedId != widget.idWallet) {
            for (var datMove in data!) {
              for (var accMove in datMove["Account"]) {
                if (accMove["id"] == widget.idWallet) {
                  for (var budgetEditMove in accMove["Budget"]) {
                    if (budgetEditMove["id_Budget"] ==
                        widget.editBudget!["id_Budget"]) {
                      budgetEditMove["Name_Budget"] = nameBudgetTextField.text;
                      budgetEditMove["Amount_Budget"] = double.tryParse(
                        amountBudgetTextField.text,
                      );
                      budgetEditMove["Color_Budget"] = selectedColorValue;
                      budgetEditMove["Period_Budget"] = selectedValue;
                      budgetEditMove["check_All"] = allCategories;
                      budgetEditMove["Category_Budget"] = resultCategories;
                      //--------------------------move and save
                      moveBudget = budgetEditMove;
                      //------delete done
                      accMove["Budget"].remove(budgetEditMove);
                      stoploop1 = true;
                      break;
                    }
                  }
                }
                if (stoploop1) break;
              }
              if (stoploop1) break;
            }
            //==========================================================
            for (var addnew in data!) {
              for (var accNewBudget in addnew["Account"]) {
                if (accNewBudget["id"] == selectedId) {
                  accNewBudget["Budget"] ??= [];
                  accNewBudget["Budget"].add(moveBudget);
                  moveAndDeleteBudget = true;
                  txtMessage = "Budget edited and moved successfully";
                  iconMassage = Icons.edit;
                  stoploop2 = true;
                  break;
                }
              }
              if (stoploop2) break;
            }
            stoploopMain = true;
          } else {
            acc["Budget"] ??= [];
            acc["Budget"].add({
              "id_Budget":
                  "Budget_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
              "Name_Budget": nameBudgetTextField.text,
              "Amount_Budget": double.tryParse(amountBudgetTextField.text),
              "Color_Budget": selectedColorValue,
              "Period_Budget": selectedValue,
              "check_All": allCategories,
              "Category_Budget": resultCategories,
            });
            txtMessage = "Budget Added successfully";
            iconMassage = Icons.wallet_travel;
          }
          stoploopMain = true;
          break;
        }
        if (stoploopMain) break;
      }
      if (stoploopMain) break;
    }
    await setData(data!);
  }

  String? txtMessage;
  IconData? iconMassage;
  String? selectedId;
  String? selectedValue;
  Map<String, dynamic> resultCategories = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Budget"),
        actions: [
          loadingAccountAvailable == false
              ? const SizedBox.shrink()
              : ElevatedButton(
                  onPressed:
                      (amountBudgetCategoryTextField.text == "" ||
                          nameBudgetTextField.text == "" ||
                          amountBudgetTextField.text == "")
                      ? null
                      : () async {
                          await saveData();
                          if (!context.mounted) return;

                          messengerBar(context, txtMessage!, iconMassage!, 1);
                          Navigator.pop(context, moveAndDeleteBudget);
                        },
                  child: const Text("Save"),
                ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),
        child: SingleChildScrollView(
          child: loadingAccountAvailable == false
              ? const Text("noooooooooooooo data 😥")
              : Column(
                  children: [
                    addAccountText(
                      context,
                      "Budget's Name",
                      Icons.account_balance_wallet_outlined,
                    ),
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          saveButton = value.trim().isEmpty;
                        });
                      },
                      keyboardType: TextInputType.text,
                      controller: nameBudgetTextField,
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
                      decoration: const InputDecoration(
                        hintText: "Budget's name",
                      ),
                    ),
                    const SizedBox(height: 10),
                    //======================================================================(Amount)
                    addAccountText(context, "Amount", Icons.payments_outlined),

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
                              numBack: amountBudgetTextField.text,
                            ),
                          ),
                        );
                        if (result != null) {
                          amountBudgetTextField.text = result.toString();
                          setState(() {});
                        }
                      },
                      amountBudgetTextField,
                      context,
                    ),
                    const SizedBox(height: 10),
                    //======================================================================(Category)
                    addAccountText(
                      context,
                      "Category",
                      Icons.category_outlined,
                    ),
                    addAccountTextField(
                      "Category",
                      () async {
                        final resultData = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CheckboxCategories(
                              resultCategories: resultCategories,
                            ),
                          ),
                        );
                        if (!mounted) return;
                        if (resultData != null) {
                          resultCategories = resultData.$1;
                          count = resultData.$2;
                          allCategories = resultData.$3;
                          if (resultCategories.isNotEmpty) {
                            if (allCategories == true) {
                              amountBudgetCategoryTextField.text = "All";
                            } else {
                              amountBudgetCategoryTextField.text =
                                  "Items (${count.toString()})";
                            }
                            setState(() {});
                          }
                        }
                      },
                      amountBudgetCategoryTextField,
                      context,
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
                                // margin: EdgeInsets.only(left: 15),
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
                    const SizedBox(height: 10),
                    addAccountText(
                      context,
                      "Account",
                      Icons.account_balance_outlined,
                    ),
                    DropdownSearch<String>(
                      items: (filter, infiniteScrollProps) {
                        List<String> allAccounts = [];
                        for (var element in data!) {
                          final accounts =
                              element["Account"] as List<dynamic>? ?? [];
                          for (var account in accounts) {
                            final name = account["Name_Account"].toString();
                            if (!allAccounts.contains(name)) {
                              allAccounts.add(name);
                            }
                          }
                        }
                        return allAccounts;
                      },
                      selectedItem: walletName,
                      decoratorProps: DropDownDecoratorProps(
                        decoration: const InputDecoration(
                          labelStyle: TextStyle(color: Colors.white),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      popupProps: PopupProps.modalBottomSheet(
                        modalBottomSheetProps: ModalBottomSheetProps(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                        ),
                        containerBuilder: (ctx, popupWidget) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 12),
                              Container(
                                margin: const EdgeInsets.only(bottom: 15),
                                width: 40,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: const Color(0xff757575),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              Expanded(child: popupWidget),
                            ],
                          );
                        },
                      ),
                      onSelected: (String? newValue) {
                        if (newValue == null) return;
                        selectedId = null;
                        for (var element in data!) {
                          final accounts =
                              element["Account"] as List<dynamic>? ?? [];
                          for (var account in accounts) {
                            if (account["Name_Account"].toString() ==
                                newValue) {
                              selectedId = account["id"]?.toString();
                              break;
                            }
                          }
                          if (selectedId != null) break;
                        }
                        setState(() {
                          walletName = newValue;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    addAccountText(
                      context,
                      "Period",
                      Icons.date_range_outlined,
                    ),
                    //==================================================================================
                    DropdownButtonFormField<String>(
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                      initialValue: selectedValue,
                      items:
                          <String>[
                            'Weekly',
                            'Monthly',
                            'Quarterly',
                            'Yearly',
                          ].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value, style: context.etitleSmall),
                            );
                          }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedValue = newValue!;
                        });
                      },
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
