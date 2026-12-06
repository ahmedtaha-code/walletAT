import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_icons.dart';
import 'package:wallet/add_all/keyboard_add_account.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/theme/extension.dart';

final List<Map<String, String>> currencies = [
  {"code": '£', "country": 'Egypt'},
  {"code": '﷼', "country": 'Saudi Arabia'},
  {"code": 'د.إ', "country": 'UAE'},
  {"code": 'KD', "country": 'Kuwait'},
  {"code": '﷼', "country": 'Qatar'},
  {"code": 'BD', "country": 'Bahrain'},
  {"code": '﷼', "country": 'Oman'},
  {"code": 'JD', "country": 'Jordan'},
  {"code": 'LBP', "country": 'Lebanon'},
  {"code": r'$', "country": 'Palestine'},
  {"code": 'IQD', "country": 'Iraq'},
  {"code": '£', "country": 'Syria'},
  {"code": '﷼', "country": 'Yemen'},
  {"code": '£', "country": 'Sudan'},
  {"code": 'LD', "country": 'Libya'},
  {"code": 'DT', "country": 'Tunisia'},
  {"code": 'DA', "country": 'Algeria'},
  {"code": 'DH', "country": 'Morocco'},
  {"code": 'UM', "country": 'Mauritania'},
  {"code": 'Sh', "country": 'Somalia'},
  {"code": 'CF', "country": 'Comoros'},
  {"code": 'Fdj', "country": 'Djibouti'},
  {"code": r'$', "country": 'United States'},
  {"code": '€', "country": 'Eurozone'},
  {"code": '£', "country": 'United Kingdom'},
  {"code": r'$', "country": 'Canada'},
  {"code": r'$', "country": 'Australia'},
  {"code": 'CHF', "country": 'Switzerland'},
  {"code": '¥', "country": 'Japan'},
  {"code": '¥', "country": 'China'},
  {"code": '₹', "country": 'India'},
  {"code": '₺', "country": 'Turkey'},
  {"code": '₽', "country": 'Russia'},
  {"code": r'R$', "country": 'Brazil'},
  {"code": 'R', "country": 'South Africa'},
  {"code": '₩', "country": 'South Korea'},
  {"code": 'kr', "country": 'Sweden'},
  {"code": 'kr', "country": 'Norway'},
  {"code": 'kr', "country": 'Denmark'},
  {"code": r'$', "country": 'Singapore'},
  {"code": r'$', "country": 'Hong Kong'},
  {"code": r'$', "country": 'New Zealand'},
];
// final List<Map<String, String>> currencies = [
//   // Arab Currencies
//   {"code": 'EGP', "country": 'Egypt'},
//   {"code": 'SAR', "country": 'Saudi Arabia'},
//   {"code": 'AED', "country": 'UAE'},
//   {"code": 'KWD', "country": 'Kuwait'},
//   {"code": 'QAR', "country": 'Qatar'},
//   {"code": 'BHD', "country": 'Bahrain'},
//   {"code": 'OMR', "country": 'Oman'},
//   {"code": 'JOD', "country": 'Jordan'},
//   {"code": 'LBP', "country": 'Lebanon'},
//   {"code": 'PLS', "country": 'Palestine'},
//   {"code": 'IQD', "country": 'Iraq'},
//   {"code": 'SYP', "country": 'Syria'},
//   {"code": 'YER', "country": 'Yemen'},
//   {"code": 'SDG', "country": 'Sudan'},
//   {"code": 'LYD', "country": 'Libya'},
//   {"code": 'TND', "country": 'Tunisia'},
//   {"code": 'DZD', "country": 'Algeria'},
//   {"code": 'MAD', "country": 'Morocco'},
//   {"code": 'MRU', "country": 'Mauritania'},
//   {"code": 'SOS', "country": 'Somalia'},
//   {"code": 'KMF', "country": 'Comoros'},
//   {"code": 'DJF', "country": 'Djibouti'},

//   // Major Global Currencies
//   {"code": 'USD', "country": 'United States'},
//   {"code": 'EUR', "country": 'Eurozone'},
//   {"code": 'GBP', "country": 'United Kingdom'},
//   {"code": 'CAD', "country": 'Canada'},
//   {"code": 'AUD', "country": 'Australia'},
//   {"code": 'CHF', "country": 'Switzerland'},
//   {"code": 'JPY', "country": 'Japan'},
//   {"code": 'CNY', "country": 'China'},
//   {"code": 'INR', "country": 'India'},
//   {"code": 'TRY', "country": 'Turkey'},
//   {"code": 'RUB', "country": 'Russia'},
//   {"code": 'BRL', "country": 'Brazil'},
//   {"code": 'ZAR', "country": 'South Africa'},
//   {"code": 'KRW', "country": 'South Korea'},
//   {"code": 'SEK', "country": 'Sweden'},
//   {"code": 'NOK', "country": 'Norway'},
//   {"code": 'DKK', "country": 'Denmark'},
//   {"code": 'SGD', "country": 'Singapore'},
//   {"code": 'HKD', "country": 'Hong Kong'},
//   {"code": 'NZD', "country": 'New Zealand'},
// ];
//new package
//dropdown_search
class AddAcount extends StatefulWidget {
  final Map? editAccount;
  const AddAcount({super.key, this.editAccount});

  @override
  State<AddAcount> createState() => _AddAcountState();
}

List<Map<String, dynamic>> colorMap = [
  {"colors": 0xFF009688}, // تركواز / أخضر غامق
  {"colors": 0xFFFF9800}, // برتقالي
  {"colors": 0xFFF44336}, // أحمر
  {"colors": 0xFF673AB7}, // بنفسجي غامق
  {"colors": 0xFF9C27B0}, // بنفسجي
  {"colors": 0xFFE91E63}, // وردي
  {"colors": 0xFF4CAF50}, // أخضر
  {"colors": 0xFF2196F3}, // أزرق
  {"colors": 0xFFFFEB3B}, // أصفر
  {"colors": 0xFF00BCD4}, // سماوي
  {"colors": 0xFF795548}, // بني
  {"colors": 0xFF607D8B}, // رمادي مزرق
  {"colors": 0xFF9E9E9E}, // رمادي
  {"colors": 0xFFFF5722}, // برتقالي داكن
  {"colors": 0xFF8BC34A}, // أخضر فاتح
  {"colors": 0xFFCDDC39}, // أخضر مصفر
  {"colors": 0xFFFFC107}, // أصفر كهرماني
  {"colors": 0xFF03A9F4}, // أزرق فاتح
  {"colors": 0xFF3F51B5}, // أزرق نيلي
  {"colors": 0xFF00E676}, // أخضر نيون
  {"colors": 0xFFFF1744}, // أحمر زاهي
  {"colors": 0xFF651FFF}, // أزرق بنسجاني داكن
  {"colors": 0xFF00B0FF}, // أزرق ساطع
  {"colors": 0xFFFFEA00}, // أصفر فاقع
  {"colors": 0xFFD500F9}, // فوشيا / بنفسجي ساطع
  {"colors": 0xFF3D5AFE}, // أزرق ملكي
  {"colors": 0xFF00E5FF}, // سماوي ساطع
  {"colors": 0xFF1DE9B6}, // تركواز فاتح
  {"colors": 0xFF76FF03}, // أخضر ليموني
  {"colors": 0xFFFF9100}, // برتقالي نيون
  {"colors": 0xFFC51162}, // وردي داكن
  {"colors": 0xFFAA00FF}, // بنفسجي فاقع
  {"colors": 0xFF00BFA5}, // أخضر تيل
  {"colors": 0xFFDD2C00}, // أحمر برتقالي
  {"colors": 0xFF2962FF}, // أزرق داكن
];

class _AddAcountState extends State<AddAcount> {
  int? selectedColorValue;
  Map<String, String>? selectedCurrency;
  String? selectedCurrencyString;
  String? selectedCountryString;
  IconData? iconData;
  String selectedValue = "General";
  bool creditNum = false;
  int creditCardNum = 0; //---------تعديل
  late TextEditingController textEditingController1;
  late TextEditingController textEditingController2;
  late TextEditingController nameTextField;

  void addAccountAndEdit() {
    if (widget.editAccount != null) {
      //------(Name)
      nameTextField.text = widget.editAccount!["Account"][0]["Name_Account"];
      saveButton = false;
      //------(Type)
      if (widget.editAccount!["Account"][0]["Bank_Num"] < 0) {
        selectedValue = "General";
        creditNum = false;
        creditCardNum = widget.editAccount!["Account"][0]["Bank_Num"];
      } else {
        selectedValue = "Credit Card";
        creditNum = true;
        saveButton = false;
        saveButton2 = false;
        creditCardNum = widget.editAccount!["Account"][0]["Bank_Num"];
        textEditingController1.text = widget
            .editAccount!["Account"][0]["Bank_Num"]
            .toString();
      }
      //------(Initial Amount)
      initialAmount = widget.editAccount!["Account"][0]["Amount"];
      double doubletoIntAmount =
          widget.editAccount!["Account"][0]["Amount"] % 1;
      if (doubletoIntAmount == 0) {
        textEditingController2.text = widget
            .editAccount!["Account"][0]["Amount"]
            .toInt()
            .toString();
      } else {
        textEditingController2.text = widget
            .editAccount!["Account"][0]["Amount"]
            .toString();
      }
      selectedColorValue =
          widget.editAccount!["Account"][0]["Color_Sub"]; //color
      //  iconData = IconData( widget.editAccount!["Account"][0]["Icon_Sub"], fontFamily: 'MaterialIcons', ); //icons
      iconData =
          iconMapping[widget.editAccount!["Account"][0]["Icon_Sub"]] ??
          Icons.help_outline; //icons
      //-----------(Currency)
      for (int i = 0; i < currencies.length; i++) {
        if (currencies[i]["country"] == widget.editAccount!["Country"]) {
          selectedCurrency = currencies[i];
          break;
        }
      }
      selectedCurrencyString = selectedCurrency!["code"];
      selectedCountryString = selectedCurrency!["country"];
    } else {
      selectedColorValue =
          colorMap[Random().nextInt(colorMap.length)]["colors"];
      iconData = paymentIcons[Random().nextInt(paymentIcons.length)];
      selectedCurrency = currencies[0];
      selectedCurrencyString = selectedCurrency!["code"];
      selectedCountryString = selectedCurrency!["country"];
    }
  }

  @override
  void initState() {
    super.initState();
    nameTextField = TextEditingController();
    textEditingController1 = TextEditingController();
    textEditingController2 = TextEditingController();
    addAccountAndEdit();
  }

  @override
  void dispose() {
    textEditingController1.dispose();
    textEditingController2.dispose();
    nameTextField.dispose();
    super.dispose();
  }

  bool saveButton = true;
  bool saveButton2 = true;
  double? initialAmount;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ElevatedButton(
              onPressed:
                  (saveButton || initialAmount == null || initialAmount == 0)
                  ? null
                  : (saveButton2 && selectedValue == 'Credit Card')
                  ? null
                  : () async {
                      String massageTxt;
                      IconData massageIcon;

                      massageTxt = "Account created successfully";
                      massageIcon = Icons.account_balance;
                      if (selectedValue != "General") {
                        creditCardNum =
                            int.tryParse(textEditingController1.text) ?? 0;
                      } else {
                        creditCardNum = -1;
                      }
                      List<dynamic> oldData = await getData();
                      if (widget.editAccount != null) {
                        bool stoploop = false;
                        for (var acount in oldData) {
                          for (var idData in acount["Account"]) {
                            if (widget.editAccount!["Account"][0]["id"] ==
                                idData["id"]) {
                              // idData["Name_Account"] = "jjjjjjj";
                              idData["Name_Account"] = nameTextField.text;
                              idData["Bank_Num"] = creditCardNum;
                              idData["Color_Sub"] = selectedColorValue;
                              idData["Icon_Sub"] = iconData!.codePoint;
                              idData["Amount"] = initialAmount;
                              stoploop = true;
                              break;
                            }
                          }
                          if (stoploop) {
                            acount["Currency"] = selectedCurrencyString;
                            acount["Country"] = selectedCountryString;
                            break;
                          }
                        }
                        massageTxt = "Account Edited Done";
                        massageIcon = Icons.edit;
                      } else {
                        Map<String, dynamic> dataAccount =
                            //
                            {
                              "Currency": selectedCurrencyString,
                              "Country": selectedCountryString,
                              "Account": [
                                {
                                  "id":
                                      "cash_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
                                  "Name_Account": nameTextField.text,
                                  "Bank_Num": creditCardNum,
                                  "Color_Sub": selectedColorValue,
                                  "Icon_Sub": iconData!.codePoint,
                                  "Amount": initialAmount,
                                  "transactions": [],
                                },
                              ],
                            };
                        oldData.add(dataAccount);
                        massageTxt = "Account created successfully";
                        massageIcon = Icons.account_balance;
                      }
                      await setData(oldData);
                      if (context.mounted) {
                        messengerBar(context, massageTxt, massageIcon, 1);
                        Navigator.of(context).pop();
                      }
                    },

              child: Row(
                children: [
                  const Icon(Icons.save_outlined),
                  const SizedBox(width: 5),
                  const Text("Save"),
                ],
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //####################################################################(Name)
                addAccountText(context, "Wallet's Name", Icons.person_outline),
                TextField(
                  controller: nameTextField,
                  onChanged: (value) {
                    setState(() {
                      saveButton = value.trim().isEmpty;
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
                ////####################################################################(type)
                addAccountText(context, "Type", Icons.payments),
                ButtonTheme(
                  alignedDropdown: true,
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedValue,
                    items: <String>['General', 'Credit Card'].map((
                      String value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: context.etitleSmall),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      newValue == "Credit Card"
                          ? creditNum = true
                          : creditNum = false;
                      setState(() {
                        selectedValue = newValue!;
                      });
                    },
                  ),
                ),
                !creditNum
                    ? const SizedBox.shrink()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          addAccountText(
                            context,
                            "Credit Card",
                            Icons.credit_card,
                          ),
                          addAccountTextField(
                            "***2324",
                            () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => KeyboardAddAccount(
                                    nameTitle: "Credit Card",
                                    numOperation: 1,
                                    disableRecordIcon: true,
                                    formatnum: false,
                                    numBack: textEditingController1.text,
                                  ),
                                ),
                              );
                              if (result != null) {
                                textEditingController1.text = result.toString();
                                saveButton2 = textEditingController1.text
                                    .trim()
                                    .isEmpty;
                                setState(() {});
                              }
                            },
                            textEditingController1,
                            context,
                          ),
                        ],
                      ),

                //####################################################################(Initial Amount)
                addAccountText(
                  context,
                  "Initial Amount",
                  Icons.account_balance_wallet_outlined,
                ),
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
                          numBack: textEditingController2.text,
                        ),
                      ),
                    );
                    if (result != null) {
                      textEditingController2.text = result.toString();
                      initialAmount =
                          double.tryParse(textEditingController2.text) ?? 0;
                      setState(() {});
                    }
                  },
                  textEditingController2,
                  context,
                ),
                //####################################################################(Colors)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        addAccountText(
                          context,
                          "Colors",
                          Icons.palette_outlined,
                        ),
                        SizedBox(
                          width: 180,
                          child: ButtonTheme(
                            alignedDropdown: true, //=== 180
                            child: DropdownButtonFormField<int>(
                              isExpanded: true,
                              menuMaxHeight: 350, // scroll
                              initialValue: selectedColorValue,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.only(top: -40),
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
                    //####################################################################(Icon)
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          addAccountText(context, "Icon", Icons.image_outlined),

                          SizedBox(
                            width: 100,
                            child: TextField(
                              onTap: () async {
                                final xx = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        AddIcons(selectedColorValue!),
                                  ),
                                );
                                if (xx != null) {
                                  iconData = xx;
                                }
                                setState(() {});
                              },
                              readOnly: true,
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(selectedColorValue!),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    width: 60,
                                    height: 10,
                                    child: Icon(
                                      iconData,
                                      size: 30,
                                      color: const Color(0xFFFFFFFF),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                addAccountText(context, "Currency", Icons.language),

                DropdownSearch<Map<String, String>>(
                  //-------------------------(DropdownSearch)
                  popupProps: PopupProps.modalBottomSheet(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        labelStyle: const TextStyle(color: Colors.grey),
                        labelText: 'Search Currency or Country ...',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.blue,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    itemBuilder: (context, item, isDisabled, isSelected) {
                      return ListTile(
                        title: Text(
                          "${item['code']}  -  ${item['country']}",
                          style: TextStyle(
                            color: context.exsecondaryContainer,
                            fontSize: 16,
                          ),
                        ),
                      );
                    },
                    containerBuilder: (context, child) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 12),
                          Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            width: 40,
                            height: 5,
                            decoration: BoxDecoration(
                              color: const Color(0xFF757575),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          Expanded(child: child),
                        ],
                      );
                    },
                  ),
                  items: (filter, loadProps) => currencies,
                  compareFn: (item1, item2) => item1["code"] == item2["code"],
                  selectedItem: selectedCurrency,
                  itemAsString: (Map<String, String> item) =>
                      "${item['code']} - ${item['country']}",
                  onSelected: (Map<String, String>? value) {
                    if (value != null) {
                      selectedCurrencyString = value["code"];
                      selectedCurrency = value;
                      selectedCountryString = value["country"];
                    }
                  },
                  decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
