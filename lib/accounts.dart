import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/details_category.dart';
import 'package:wallet/homepage.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/image_category.dart';
import 'package:wallet/set_account/account_setting.dart';
import 'package:wallet/theme/extension.dart';
import 'addcash/walletadd.dart';
import 'package:jiffy/jiffy.dart';
import 'add_all/show_json.dart';

class Accounts extends StatefulWidget {
  const Accounts({super.key});

  @override
  State<Accounts> createState() => _AccountsState();
}

class _AccountsState extends State<Accounts> {
  @override
  void initState() {
    super.initState();
    loadAccounts();
  }

  // String? lastDate;

  List? data;
  Map? setting;
  String? currency;
  String? idAccount; //---------------------------------------------Setting
  String? nameAccount;
  int? colorAccount;
  int? iconAccount;
  double? amountAccount;
  List? transactionsAccount;
  double totalCategoryAmount = 0;
  bool loading = true;
  bool loadData = true;
  String? idEditTrans;

  void accountData() {
    if (idAccount != null) {
      for (var dat in data!) {
        List account = dat["Account"];
        for (var acco in account) {
          if (acco["id"] == idAccount) {
            idEditTrans = acco["id"];
            nameAccount = acco["Name_Account"];
            colorAccount = acco["Color_Sub"];
            iconAccount = acco["Icon_Sub"];
            amountAccount = acco["Amount"];
            transactionsAccount = acco["transactions"];
            currency = dat["Currency"];
            break;
          }
        }
      }
    } else {
      currency = data![0]["Currency"];
      nameAccount = data![0]["Account"][0]["Name_Account"];
      idEditTrans = data![0]["Account"][0]["id"];
      colorAccount = data![0]["Account"][0]["Color_Sub"];
      iconAccount = data![0]["Account"][0]["Icon_Sub"];
      amountAccount = data![0]["Account"][0]["Amount"];
      transactionsAccount = data![0]["Account"][0]["transactions"];
    }
  }

  Future<void> loadAccounts() async {
    try {
      data = await getData();
      setting = await getSetting();
      if (setting!.isNotEmpty) {
        if (setting!["saveId"] != null) {
          for (var account in data!) {
            for (var ss in account["Account"]) {
              if (ss["id"] == setting!["saveId"]) {
                idAccount = setting!["saveId"];
                break;
              }
            }
          }
        }
      } else {
        setting = {};
      }
      if (data!.isNotEmpty) {
        accountData();
        loading = false;
      } else {
        data = [];
      }
    } catch (e) {
      data = [];
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    }
    loadData = false;
    setState(() {});
  }

  final formatter = NumberFormat('#,##0.##');
  Widget overview(BuildContext context) {
    double expense = 0;
    double income = 0;
    double transfer = 0;
    if (data == null || data!.isEmpty) {
      return const SizedBox.shrink();
    } else if (transactionsAccount == null || transactionsAccount!.isEmpty) {
      return noTransactions(context);
    }

    for (int i = 0; i < transactionsAccount!.length; i++) {
      if (transactionsAccount![i]["type"] == "Income") {
        income += (transactionsAccount![i]["Amount_transactions"]);
      }
      if (transactionsAccount![i]["type"] == "Expense") {
        expense += (transactionsAccount![i]["Amount_transactions"]);
      }
      if (transactionsAccount![i]["type"] == "Transfer") {
        transfer += (transactionsAccount![i]["Amount_transactions"]);
      }
    }
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      color: context.exprimaryContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: const Icon(Icons.bar_chart_rounded, color: Colors.green),
              ),
              Text(
                "OverView",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: context.exsecondaryContainer,
                ),
              ),
            ],
          ),
          Row(
            children: [
              accountOverView(
                "Income",
                "$currency ${income.toString()}",
                const Color(0xFF4CAF50),
                Icons.arrow_upward,
                context,
              ),
              accountOverView(
                "Expense",
                "$currency ${expense.toString()}",
                const Color(0xFFE91E63),
                Icons.arrow_downward,
                context,
              ),
              transfer != 0
                  ? accountOverView(
                      "Transfer",
                      "$currency ${transfer.toString()}",
                      const Color(0xFF9C27B0),
                      Icons.swap_horiz,
                      context,
                    )
                  : SizedBox.shrink(),
              accountOverView(
                "Total",
                "$currency ${(transfer + expense + income).toString()}",
                const Color(0xFF2196F3),
                Icons.drag_handle_rounded,
                context,
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTransactionItems(BuildContext context) {
    List<Widget> widgets = [];

    if (transactionsAccount == null || transactionsAccount!.isEmpty) {
      return widgets;
    }

    final reversedList = transactionsAccount!.reversed.toList();

    String? tempLastDate;

    for (int i = 0; i < reversedList.length; i++) {
      final e = reversedList[i];
      String currentDate = e["Date"].split('T')[0];
      bool isLastItemInDay = false;
      //----------------------------------------last line
      if (i == reversedList.length - 1) {
        isLastItemInDay = true;
      } else {
        if (reversedList[i + 1]["Date"].split('T')[0] != currentDate) {
          isLastItemInDay = true;
        }
      }

      if (tempLastDate != currentDate) {
        tempLastDate = currentDate;
        double calculatedDayTotal = 0;
        for (var item in reversedList) {
          if (item["Date"].split("T")[0] == currentDate) {
            calculatedDayTotal += (item["Amount_transactions"] as num)
                .toDouble();
          }
        }

        widgets.add(
          Container(
            margin: const EdgeInsets.only(top: 10, left: 8, right: 8),
            decoration: BoxDecoration(
              color: context.exprimaryContainer,

              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              children: [
                Text(
                  Jiffy.parse(tempLastDate.toString()).date.toString(),
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,

                    color: context.exsecondaryContainer,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Jiffy.parse(tempLastDate.toString()).EEEE,
                          style: context.exdisplaySmall,
                        ),
                        Text(
                          Jiffy.parse(tempLastDate.toString()).yMMM,
                          style: context.exdisplaySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                blurAmount(
                  Text(
                    "$currency ${formatter.format(calculatedDayTotal)} ",
                    style: TextStyle(
                      color: calculatedDayTotal > 0
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFF44336),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context,
                ),
              ],
            ),
          ),
        );
      }

      widgets.add(
        GestureDetector(
          onTap: () async {
            bool? delete = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsCategory(
                  dataCategory: e,
                  nameWallet: nameAccount!,
                  idAccoutWallet: idEditTrans!,
                ),
              ),
            );
            if (delete == true) {
              await removetransaction(e["transaction_id"]);
            }
            await loadAccounts();
          },
          onLongPressStart: (details) {
            showMenu(
              context: context,
              position: RelativeRect.fromLTRB(
                details.globalPosition.dx,
                details.globalPosition.dy,
                MediaQuery.of(context).size.width - details.globalPosition.dx,
                0,
              ),
              items: [
                PopupMenuItem(
                  onTap: () async {
                    await removetransaction(e["transaction_id"]);
                    await loadAccounts();
                    if (context.mounted) {
                      messengerBar(
                        context,
                        "Category Deleted successfully",
                        Icons.delete,
                        1,
                      );
                    }
                  },
                  child: popMenu(
                    context,
                    "Delete",
                    Icons.delete,
                    const Color(0xFFF44336),
                  ),
                ),

                if (e["category"] != "Goal") ...[
                  PopupMenuItem(
                    child: popMenu(
                      context,
                      "Edit",
                      Icons.edit,
                      const Color(0xFF2196F3),
                    ),

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Walletadd(
                            editTrans: e,
                            idAccountEdit: idEditTrans,
                          ),
                        ),
                      );
                      await loadAccounts();
                    },
                  ),
                ],
              ],
            );
          },

          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            margin: const EdgeInsets.symmetric(horizontal: 8),

            decoration: BoxDecoration(
              color: context.exonPrimaryContainer,
              borderRadius: isLastItemInDay
                  ? const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    )
                  : BorderRadius.zero,
            ),
            child: Row(
              children: [
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Color(e["category_Color"]),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child:
                      // Icon( IconData(e["category_Icon"], fontFamily: 'MaterialIcons'), size: 20, ),
                      Icon(
                        iconMapping[e["category_Icon"]] ?? Icons.help_outline,
                        size: 20,
                      ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e["category"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: context.exsecondaryContainer,
                          ),
                        ),
                        Text(
                          e["type"],
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF757575),
                          ),
                        ),
                        e["Description_transactions"] != ""
                            ? Text(
                                '" ${e["Description_transactions"]} "',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF757575),
                                ),
                              )
                            : const SizedBox.shrink(),
                        e["Camera_Gallery"] != ""
                            ? InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      opaque: false,
                                      pageBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) => ImageCategory(
                                            e["Camera_Gallery"],
                                          ),
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) {
                                            return FadeTransition(
                                              opacity: animation,
                                              child: child,
                                            );
                                          },
                                    ),
                                  );
                                },
                                child: Container(
                                  color: const Color(0xFFF44336),

                                  margin: const EdgeInsets.only(top: 10),
                                  child: Image.file(
                                    width: 40,
                                    height: 40,
                                    File("${e["Camera_Gallery"]}"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    blurAmount(
                      Text(
                        "$currency ${formatter.format(e["Amount_transactions"])}",
                        style: TextStyle(
                          fontSize: 12,
                          color: (e["Amount_transactions"] as num) < 0
                              ? const Color(0xFFF44336)
                              : const Color(0xFF2196F3),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      context,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      timeWidget(DateTime.parse(e["time"])),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    return widgets;
  }

  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return loadData
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : Scaffold(
            floatingActionButton: loading
                ? const SizedBox.shrink()
                : FloatingActionButton(
                    splashColor: const Color(0xFFF44336),
                    backgroundColor: const Color(0xFF2196F3),
                    foregroundColor: const Color(0xffffffff),
                    onPressed: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Walletadd()),
                      );
                      await loadAccounts();
                    },
                    child: Icon(Icons.add),
                  ),
            body: ListView(
              children: [
                loading
                    ? noData(context, () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => AddAcount()),
                        );
                        await loadAccounts();
                      })
                    : Container(
                        decoration: BoxDecoration(
                          color: context.exprimaryContainer,
                        ),
                        // height: 200,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 18, top: 10),
                              child: Text(
                                "My Accounts in Wallet",
                                style: context.exbodySmall,
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () async {
                                      await loadAccounts();

                                      if (context.mounted) {
                                        idAccount =
                                            await showModalBottomSheet(
                                              isScrollControlled: true,
                                              barrierColor: const Color(
                                                0xf0000000,
                                              ).withValues(alpha: 0.8),
                                              context: context,
                                              builder: (context) {
                                                return DraggableScrollableSheet(
                                                  expand: false,
                                                  initialChildSize: 0.5,
                                                  maxChildSize: 0.7,
                                                  minChildSize: 0.4,
                                                  builder: (context, scrollController) {
                                                    return Column(
                                                      children: [
                                                        SingleChildScrollView(
                                                          controller:
                                                              scrollController,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                .spaceBetween,
                                                            children: [
                                                              const SizedBox(
                                                                height: 35,
                                                                width: 35,
                                                              ),
                                                              Container(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      bottom:
                                                                          15,
                                                                      top: 10,
                                                                    ),
                                                                width: 40,
                                                                height: 5,
                                                                decoration: BoxDecoration(
                                                                  color: const Color(
                                                                    0xFF757575,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        10,
                                                                      ),
                                                                ),
                                                              ),
                                                              IconButton(
                                                                onPressed: () async {
                                                                  await Navigator.push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (
                                                                            context,
                                                                          ) =>
                                                                              const AccountSetting(),
                                                                    ),
                                                                  );

                                                                  if (context
                                                                      .mounted) {
                                                                    // Navigator.pop(
                                                                    //   context,
                                                                    // );
                                                                    Navigator.pushReplacement(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (
                                                                              context,
                                                                            ) =>
                                                                                const HomePage(),
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                                icon: const Icon(
                                                                  Icons
                                                                      .settings,
                                                                  color: Color(
                                                                    0xFF757575,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: ListView.builder(
                                                            shrinkWrap:
                                                                true, //----
                                                            controller:
                                                                scrollController,
                                                            itemCount:
                                                                data!.length,
                                                            itemBuilder: (context, i) {
                                                              String
                                                              currencyname =
                                                                  data![i]["Currency"];
                                                              List account =
                                                                  data![i]["Account"];
                                                              return Column(
                                                                children: [
                                                                  ...account.map((
                                                                    account,
                                                                  ) {
                                                                    String
                                                                    nameAccount =
                                                                        account["Name_Account"];
                                                                    double
                                                                    amount =
                                                                        account["Amount"];
                                                                    int
                                                                    creditCard =
                                                                        account["Bank_Num"];
                                                                    int
                                                                    iconsAmount =
                                                                        account["Icon_Sub"];
                                                                    int
                                                                    colorAmount =
                                                                        account["Color_Sub"];

                                                                    return InkWell(
                                                                      onTap: () {
                                                                        Navigator.pop(
                                                                          context,
                                                                          account["id"],
                                                                        );
                                                                      },
                                                                      child: Container(
                                                                        margin: const EdgeInsets.only(
                                                                          bottom:
                                                                              20,
                                                                          top:
                                                                              20,
                                                                        ),
                                                                        child: Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            Container(
                                                                              margin: EdgeInsets.all(
                                                                                10,
                                                                              ),
                                                                              width: 30,
                                                                              height: 30,
                                                                              decoration: BoxDecoration(
                                                                                color: Color(
                                                                                  colorAmount,
                                                                                ),
                                                                                borderRadius: BorderRadius.circular(
                                                                                  5,
                                                                                ),
                                                                              ),
                                                                              child:
                                                                                  //Icon( IconData( iconsAmount, fontFamily: 'MaterialIcons', ), ),
                                                                                  Icon(
                                                                                    iconMapping[iconsAmount] ??
                                                                                        Icons.help_outline,
                                                                                  ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Column(
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    nameAccount,
                                                                                    maxLines: 1,
                                                                                    overflow: TextOverflow.ellipsis,
                                                                                    style: context.exbodySmall,
                                                                                  ),
                                                                                  Container(
                                                                                    padding: const EdgeInsets.all(
                                                                                      5,
                                                                                    ),
                                                                                    decoration: BoxDecoration(
                                                                                      borderRadius: BorderRadius.circular(
                                                                                        10,
                                                                                      ),
                                                                                    ),
                                                                                    child:
                                                                                        creditCard <
                                                                                            0
                                                                                        ? const SizedBox.shrink()
                                                                                        : Text(
                                                                                            "Credit Card : $creditCard",
                                                                                            maxLines: 1,
                                                                                            overflow: TextOverflow.ellipsis,
                                                                                            style: const TextStyle(
                                                                                              fontSize: 14,
                                                                                              color: Colors.grey,
                                                                                              fontWeight: FontWeight.bold,
                                                                                            ),
                                                                                          ),
                                                                                  ),
                                                                                  FittedBox(
                                                                                    child: Text(
                                                                                      "Amount : ${formatter.format(amount)}",
                                                                                      style: context.exbodySmall,
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),

                                                                            Container(
                                                                              margin: const EdgeInsets.all(
                                                                                10,
                                                                              ),
                                                                              child: Text(
                                                                                currencyname,
                                                                                style: context.extitleMedium,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }),
                                                                ],
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                            ) ??
                                            setting!["saveId"];
                                      }
                                      if (idAccount != null) {
                                        setting!["saveId"] = idAccount;
                                        loadAccounts();
                                        await setSetting(setting!);
                                      } else {
                                        idAccount = "No data id";
                                      }
                                    },
                                    child: Stack(
                                      children: [
                                        Container(
                                          height: 90,
                                          margin: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            color: Color(
                                              colorAccount ?? 0xFF000000,
                                            ),
                                            image: DecorationImage(
                                              image: AssetImage(
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? "images/aDarkmode.png"
                                                    : "images/a.png",
                                              ),
                                              fit: BoxFit.fill,
                                              opacity: 0.4,
                                            ),
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                    ),
                                                height: 45,
                                                width: 45,
                                                decoration: BoxDecoration(
                                                  color: Color(
                                                    colorAccount ?? 0xFF000000,
                                                  ),
                                                  shape: BoxShape.circle,
                                                  image: DecorationImage(
                                                    image: AssetImage(
                                                      Theme.of(
                                                                context,
                                                              ).brightness ==
                                                              Brightness.dark
                                                          ? "images/starLightDarkMode.jpg"
                                                          : "images/starLight.png",
                                                    ),
                                                    fit: BoxFit.fill,
                                                    opacity: 0.4,
                                                  ),
                                                ),
                                                child:
                                                    //  Icon( IconData( iconAccount ?? Icons.error.codePoint, fontFamily: 'MaterialIcons', ), size: 30, ),
                                                    Icon(
                                                      iconMapping[iconAccount] ??
                                                          Icons.error,
                                                      size: 30,
                                                    ),
                                              ),
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 220,
                                                        child: Text(
                                                          nameAccount ??
                                                              "No data",
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                            color: const Color(
                                                              0xffffffff,
                                                            ),
                                                            fontSize: 20,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 8,
                                                            ),
                                                        child: Icon(
                                                          Icons.expand_more,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  Container(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    width: 250,
                                                    child: FittedBox(
                                                      fit: BoxFit.scaleDown,
                                                      child: blurAmount(
                                                        Text(
                                                          "${currency ?? "No data"} ${formatter.format(amountAccount ?? 0)}", // max 19
                                                          style:
                                                              const TextStyle(
                                                                color: Color(
                                                                  0xffffffff,
                                                                ),
                                                                fontSize: 20,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                        context,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        Positioned(
                                          bottom: 0,
                                          right: 0,
                                          child: IconButton.filled(
                                            style: IconButton.styleFrom(
                                              backgroundColor: const Color(
                                                0xFF6C4BC4,
                                              ),
                                              foregroundColor: const Color(
                                                0xffffffff,
                                              ),
                                            ),
                                            onPressed: () async {
                                              Navigator.of(context).push(
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const AddAcount(),
                                                ),
                                              );
                                            },
                                            icon: const Icon(Icons.add),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                overview(context),
                ...(loading
                    ? [const SizedBox.shrink()]
                    : _buildTransactionItems(context)),

                const SizedBox(height: 70),
              ],
            ),
          );
  }
}
