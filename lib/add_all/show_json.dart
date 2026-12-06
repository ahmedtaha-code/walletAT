import 'dart:convert';
import 'dart:io';
//------------------------------------
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet/homepage.dart';
import 'package:wallet/theme/extension.dart';

//================================================================================Setting
//=====================================================(Set Setting)
Future<void> setSetting(Map data) async {
  final pref = await SharedPreferences.getInstance();
  await pref.setString("setting", jsonEncode(data));
}

//======================================================(Get Settting)
Future<Map<String, dynamic>> getSetting() async {
  final pref = await SharedPreferences.getInstance();
  String? getJSON = pref.getString("setting");
  if (getJSON != null) {
    Map<String, dynamic> allSetting = jsonDecode(getJSON);
    return allSetting;
  }
  return {};
}

//=====================================================(Remove Goal)
Future<void> removeGoal(String id) async {
  Map goalData = await getSetting();
  goalData["goal"].removeWhere((del) => (id == del["idGoal"]));
  await setSetting(goalData);
}

//=====================================================(Remove Goal list)

Future<void> setData(List<dynamic> data) async {
  final pref = await SharedPreferences.getInstance();
  await pref.setString("walletJson", jsonEncode(data));
}

//====---------------------------------------------------------------------------=Get Data
Future<List<dynamic>> getData() async {
  final pref = await SharedPreferences.getInstance();
  String? getJSON = pref.getString("walletJson");
  if (getJSON != null) {
    List<dynamic> allAccounts = jsonDecode(getJSON);
    return allAccounts;
  }
  return [];
}

//====---------------------------------------------------------------------------= Remove Account and Img

Future<void> removeAccountAndImg(int numAccount) async {
  List dataA;
  dataA = await getData();
  //===========================================delete images
  for (int i = 0; i < dataA.length; i++) {
    if (i == numAccount) {
      //print(dataA[i]["Account"]);
      for (var tras in dataA[i]["Account"]) {
        for (var sub in tras["transactions"]) {
          if (sub["Camera_Gallery"] != "") {
            if (await File(sub["Camera_Gallery"]).exists()) {
              final cacheDir = await getTemporaryDirectory();
              final fileName = sub["Camera_Gallery"].toString().split('/').last;
              final file = File('${cacheDir.path}/$fileName');
              if (await file.exists()) {
                try {
                  await file.delete();
                  // print("${file.path}");
                } catch (e) {
                  // print(e);
                }
              }
            }
            if (await File(sub["Camera_Gallery"]).exists()) {
              final file = File(sub["Camera_Gallery"].toString());
              if (await file.exists()) {
                try {
                  await file.delete();
                  // print("${file.path}");
                } catch (e) {
                  // print(e);
                }
              }
            }
          }
        }
      }
    }
  }

  dataA.removeAt(numAccount);
  await setData(dataA);
}
//====---------------------------------------------------------------------------= Remove transaction

Future<void> removetransaction(String id) async {
  List dataRe;
  dataRe = await getData();

  for (var currencyGroup in dataRe) {
    for (var transactionGroup in currencyGroup["Account"]) {
      for (var sub in transactionGroup["transactions"]) {
        if (sub["transaction_id"] == id) {
          transactionGroup["Amount"] =
              transactionGroup["Amount"] - sub["Amount_transactions"];
          if (sub["Camera_Gallery"] != "") {
            if (await File(sub["Camera_Gallery"]).exists()) {
              final cacheDir = await getTemporaryDirectory();
              final fileName = sub["Camera_Gallery"].toString().split('/').last;
              final file = File('${cacheDir.path}/$fileName');
              if (await file.exists()) {
                try {
                  await file.delete();
                  // print("${file.path}");
                } catch (e) {
                  // print(e);
                }
              }
            }
            if (await File(sub["Camera_Gallery"]).exists()) {
              final file = File(sub["Camera_Gallery"].toString());
              if (await file.exists()) {
                try {
                  await file.delete();
                  // print("${file.path}");
                } catch (e) {
                  // print(e);
                }
              }
            }
          }
        }
      }
      transactionGroup["transactions"].removeWhere(
        (sub) => sub["transaction_id"] == id,
      );
    }
  }
  await setData(dataRe);
}

//================================================================================
//====---------------------------------------------------------------------------= Remove budget
Future<void> removeBudget(String idbudget, String idData) async {
  List dataRe;
  dataRe = await getData();
  for (var currencyGroup in dataRe) {
    for (var account in currencyGroup["Account"]) {
      if (idData == account["id"]) {
        for (var budget in account["Budget"]) {
          if (budget["id_Budget"] == idbudget) {
            account["Budget"].removeWhere(
              (sub) => sub["id_Budget"] == idbudget,
            );
            break;
          }
        }
      }
    }
  }
  await setData(dataRe);
}

//====---------------------------------------------------------------------------=Get Remove
Future<void> clearData() async {
  final pref = await SharedPreferences.getInstance();
  pref.clear();
}

class ShowJson extends StatefulWidget {
  const ShowJson({super.key});

  @override
  State<ShowJson> createState() => _ShowJsonState();
}

class _ShowJsonState extends State<ShowJson> {
  bool isLoadingSetting = true;
  Map? dataSetting;
  bool isLoading = true;
  List? data;
  String? zz;
  double? zd;
  int? zi;
  @override
  void initState() {
    super.initState();

    loadAccounts();
  }

  Future<void> loadAccounts() async {
    data = await getData();
    dataSetting = await getSetting();
    if (data!.isNotEmpty) {
      isLoading = false;
    } else {
      isLoading = false;
    }

    if (dataSetting!.isNotEmpty) {
      isLoadingSetting = false;
    } else {
      isLoadingSetting = false;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("JSON"),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
                (route) => false,
              );
            },
            child: const Text("Exit"),
          ),
        ],
      ),
      body: ListView(
        //===============================================================
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: () {
                  clearData();
                  setState(() {
                    data = [];
                    dataSetting = {};
                  });
                },
                child: const Text("Clean Data"),
              ),
              //====================================================(show Data)
              ElevatedButton(
                onPressed: () async {
                  List? xx = await getData();
                  zz = xx[0]["Account"][0]["id"];
                  setState(() {});
                },
                child: const Text("show Data"),
              ),
            ],
          ),

          Text(zz ?? "show"),

          const Divider(),
          const Divider(),
          //================================================================================================================(JSON Setting)
          const SizedBox(height: 10),
          const Text("Setting"),
          isLoadingSetting
              ? const Center(child: CircularProgressIndicator())
              : dataSetting != null && dataSetting!.isNotEmpty
              ? Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.exonPrimaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    const JsonEncoder.withIndent('  ').convert(dataSetting!),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                )
              : const Center(child: Text(" No Data (Setting)")),

          const Divider(),
          const Divider(),
          //================================================================================================================(JSON Data)
          const SizedBox(height: 10),
          const Text("JSON Data"),
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : data != null && data!.isNotEmpty
              ? Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.exonPrimaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    const JsonEncoder.withIndent('  ').convert(data!),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                )
              : const Center(child: Text("No Data (Data JSON)")),
        ],
      ),
    );
  }
}

final List<String> periodsOrder = ['Weekly', 'Monthly', 'Quarterly', 'Yearly'];
// List<Map<String, dynamic>> dataBase = [
//   {
//     "Currency": "EGP",
//     "Country": "Egypt",
//     "Account": [
//       {
//         "id": "Cash_1",
//         "Name_Account": "name Cash 1", //----------------
//         "logo_image": "Cash", //---??
//         "Bank_Num": 0.0, //---??
//         "Color_Sub": "#000052", //------------------> double
//         "Icon_Sub": "Icons.star", //----------------> int
//         "Amount": 50000.00, //----------------------> double
//         "Total_Amount_transactions": 700.90, //---??
//         "Budget": [
//           {
//             "id_Budget": "Budget_12314",
//             "Name_Budget": "name",
//             "Amount_Budget": 10000.10,
//             "Color_Budget": 999099,
//             "Period_Budget":
//                 "Monthly", //'Weekly', 'Monthly', 'Quarterly', 'Yearly',
//             "check_All": true,
//             "Category_Budget": [
//               {
//                 "Food & Drinks": {
//                   "subcategories": [
//                     {"name": "Bar, cafe"},
//                     {"name": "Groceries"},
//                     {"name": "Restaurant, fast-food"},
//                   ], //.....
//                 },
//               },
//             ],
//           },
//         ],

//         "transactions": [
//           {
//             "transaction_id": "t_001", //--
//             "Date": "09/12/2026", //--1
//             "time": "11:30 Am", //--1
//             "type": "expense", //-??
//             "category": "Food", //-
//             "category_Color": "#22242A", //-
//             "category_Icon": "Icons_food", //-
//             "Description_transactions":
//                 "super market aa,massdassd sdffdgdgdg", //-1
//             "Amount_transactions": 700.90, //--
//             "Camera_Gallery": "photo.jpg",
//             "location": {
//               "latitude": 30.0400,
//               "longitude": 31.2300,
//               "place_name": "street , supermarket",
//             },
//           },
//           {},
//         ],
//       },
//       {},
//     ],
//   },
//   {},
// ];
// //========================================================================================

// Map<String, dynamic> setting = {
//   "saveId": "cash_123",
//   "DarkMode": true,
//   "BlurAmount": true,
//   "Biometric": true,
//   "Location": true,
//   "goal": [
//     {
//       "idGoal": "9999999",
//       "nameGoal": "Car",
//       "status": "ONGOING", //ACHIEVE//===========================جديد
//       "amountGoal": 500,

//       "totalGoal": 0,

//       "targetDate": "9-10-2020",
//       "doneAchieve": "9-10-2020",
//       "colorGoal": 9879898,
//       "withdrawORdeposite": [
//         {
//           "id_withdrawORdeposite": "098098",
//           "type_withdrawORdeposite": "deposite",
//           "amount_withdrawORdeposite": 1000.55,
//           "Date_withdrawORdeposite": "10-8-2026",
//           "image_withdrawORdeposite": "images/deposit_line.png",
//         },
//       ],
//     },
//   ],
// };
