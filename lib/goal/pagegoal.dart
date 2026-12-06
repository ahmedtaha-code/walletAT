import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/keyboard_add_account.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/goal/addgoal.dart';
import 'package:wallet/theme/extension.dart';

class PageGoal extends StatefulWidget {
  final Map goalData;
  const PageGoal({super.key, required this.goalData});

  @override
  State<PageGoal> createState() => _PageGoalState();
}

class _PageGoalState extends State<PageGoal> {
  List? data;
  final formatter = NumberFormat('#,##0.##');

  Future<void> addDeposite(double resultDeposite, String txt) async {
    try {
      Map setting = await getSetting();

      if (setting.isNotEmpty) {
        for (var goal in setting["goal"]) {
          if (goal["idGoal"] == widget.goalData["idGoal"]) {
            goal["totalGoal"] = goal["totalGoal"] + resultDeposite;

            var newData = {
              "id_withdrawORdeposite":
                  "Deposite_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
              "type_withdrawORdeposite": (txt == "Deposit")
                  ? "Deposit"
                  : (txt == "Withdraw")
                  ? "Withdraw"
                  : "Achieve",
              "amount_withdrawORdeposite": resultDeposite,
              "Date_withdrawORdeposite": DateTime.now().toIso8601String(),
              "image_withdrawORdeposite": (txt == "Deposit")
                  ? "images/deposit_line.png"
                  : (txt == "Withdraw")
                  ? "images/withdraw_line.png"
                  : "images/achieve.png",
            };
            goal["withdrawORdeposite"].add(newData);

            widget.goalData["totalGoal"] = goal["totalGoal"];
            if (widget.goalData["withdrawORdeposite"] == null) {
              widget.goalData["withdrawORdeposite"] = [];
            }
            (widget.goalData["withdrawORdeposite"] as List).add(newData);
            setState(() {});
          }
        }
      }

      await setSetting(setting);
    } catch (e) {
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    }
  }

  Future<void> removeGoalList(String id) async {
    Map settingData = await getSetting();
    //=============================================================================تعديل حالة ONGOING , ACHIEVE
    if (settingData["goal"] != null && settingData["goal"] is List) {
      for (var goal in settingData["goal"]) {
        if (goal["idGoal"] == widget.goalData["idGoal"]) {
          if (goal["withdrawORdeposite"] != null &&
              goal["withdrawORdeposite"] is List) {
            if (goal["status"] == "ACHIEVE") {
              if (goal["amountGoal"] <= goal["amountGoal"]) {
                goal["status"] = "ONGOING";
                widget.goalData["status"] = "ONGOING";
              }
            }
            var numRemove = goal["withdrawORdeposite"].firstWhere(
              (del) => del["id_withdrawORdeposite"] == id,
            );
            goal["totalGoal"] =
                goal["totalGoal"] - numRemove["amount_withdrawORdeposite"];
            //--------------------
            widget.goalData["totalGoal"] = goal["totalGoal"];
            setState(() {});
            //--------------------
            (goal["withdrawORdeposite"] as List).removeWhere(
              (del) => del["id_withdrawORdeposite"] == id,
            );
            break;
          }
        }
      }
    }

    if (widget.goalData["withdrawORdeposite"] != null) {
      (widget.goalData["withdrawORdeposite"] as List).removeWhere(
        (del) => del["id_withdrawORdeposite"] == id,
      );
    }
    await setSetting(settingData);
  }

  List<Widget> subData() {
    List sub = widget.goalData["withdrawORdeposite"].reversed.toList();
    List<Widget> newWidgets = [];
    if (sub.isEmpty) {
      return newWidgets;
    }
    String? saveDate;

    for (int i = 0; i < sub.length; i++) {
      String current = sub[i]["Date_withdrawORdeposite"].split("T")[0];
      double calculatedDayTotal = 0;
      if (saveDate != current) {
        saveDate = current;

        for (var item in sub) {
          if (item["Date_withdrawORdeposite"].split("T")[0] == current) {
            calculatedDayTotal += (item["amount_withdrawORdeposite"] as num)
                .toDouble();
          }
        }
        newWidgets.add(
          Container(
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(color: context.exprimaryContainer),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              children: [
                Text(
                  Jiffy.parse(
                    sub[i]["Date_withdrawORdeposite"],
                  ).date.toString(),
                  style: const TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Jiffy.parse(sub[i]["Date_withdrawORdeposite"]).EEEE,
                          style: context.exdisplaySmall,
                        ),
                        Text(
                          Jiffy.parse(sub[i]["Date_withdrawORdeposite"]).yMMM,
                          style: context.exdisplaySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  "EGP ${formatter.format(calculatedDayTotal)} ",
                  style: TextStyle(
                    color: calculatedDayTotal > 0
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFF44336),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      newWidgets.add(
        GestureDetector(
          onTap: () async {},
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
                    await removeGoalList(sub[i]["id_withdrawORdeposite"]);
                    if (mounted) {
                      messengerBar(
                        context,
                        "Deleted successfully",
                        Icons.delete,
                        1,
                      );
                    }
                    setState(() {});
                  },
                  child: popMenu(
                    context,
                    "Delete",
                    Icons.delete,
                    const Color(0xffF44336),
                  ),
                ),
              ],
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            color: context.exonPrimaryContainer,
            child: Row(
              children: [
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Color(widget.goalData["colorGoal"]),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Image.asset(
                        sub[i]["image_withdrawORdeposite"],
                        height: 30,
                        width: 30,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sub[i]["type_withdrawORdeposite"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: context.exsecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatter.format(sub[i]["amount_withdrawORdeposite"]),
                      style: TextStyle(
                        fontSize: 12,
                        color: (sub[i]["amount_withdrawORdeposite"] as num) < 0
                            ? const Color(0xFFF44336)
                            : const Color(0xFF2196F3),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      timeWidget(
                        DateTime.parse(sub[i]["Date_withdrawORdeposite"]),
                      ), //============================================================تعديل  الوقت بعدين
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
    return newWidgets;
  }
  //==============================================================================

  Future<void> loadAccounts() async {
    try {
      data = await getData();
      if (data!.isNotEmpty) {
      } else {
        data = [];
      }
      setState(() {});
    } catch (e) {
      data = [];
    }
  }

  //==============================================================================
  @override
  void initState() {
    super.initState();
    loadAccounts();
  }

  //==============================================================================(Done achieve)
  Future<void> saveTransactionsWallet(String idWallet) async {
    if (data != null) {
      for (var acc in data!) {
        for (var tran in acc["Account"]) {
          if (tran["id"] == idWallet) {
            tran["transactions"].add({
              "transaction_id":
                  "goal_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}", //--
              "Date": DateTime.now().toIso8601String(),
              "time": DateTime.now().toIso8601String(),
              "type": "Goal",
              "category": "Goal", //-
              "category_Color": Color(0xFFD4AF37).toARGB32(), //-Gold
              "category_Icon": Icons.emoji_events.codePoint, //-
              "Description_transactions": widget.goalData["nameGoal"], //-
              "Amount_transactions": -widget.goalData["totalGoal"], //--
              "Camera_Gallery": "",
              "location": {
                "latitude": null,
                "longitude": null,
                "place_name": null,
              },
            });
            await setData(data!);
            break;
          }
        }
      }
    }
    Map settingData = await getSetting();
    for (var goal in settingData["goal"]) {
      if (widget.goalData["idGoal"] == goal["idGoal"]) {
        goal["status"] = "ACHIEVE";
        goal["doneAchieve"] = DateTime.now().toIso8601String();
        break;
      }
    }
    await setSetting(settingData);
    widget.goalData["status"] = "ACHIEVE";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    int goalDate = Jiffy.parse(
      widget.goalData["targetDate"],
    ).diff(Jiffy.now(), unit: Unit.day).toInt();
    double line = widget.goalData["totalGoal"] / widget.goalData["amountGoal"];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Goal"),
        actions: [
          IconButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Addgoal(goalDataEdit: widget.goalData),
                ),
              );
              Map settingData = await getSetting();

              for (var goalUpdate in settingData["goal"]) {
                if (goalUpdate["idGoal"] == widget.goalData["idGoal"]) {
                  widget.goalData.clear();
                  widget.goalData.addAll(goalUpdate);
                  break;
                }
              }
              setState(() {});
            },
            icon: const Icon(Icons.edit),
            iconSize: 30,
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () async {
              final result = await showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text(
                      "Do you really want to delete this goal ?",
                      style: context.exdisplayMedium,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text("Delete"),
                      ),
                    ],
                  );
                },
              );
              if (result != null && context.mounted) {
                messengerBar(
                  context,
                  "Goal Deleted successfully",
                  Icons.delete,
                  1,
                );
                Navigator.pop(context, true);
              }
            },
            icon: const Icon(Icons.delete),
            iconSize: 30,
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            margin: const EdgeInsets.only(top: 15, bottom: 5),
            color: context.exprimaryContainer,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.goalData["nameGoal"],
                  style: context.exdisplayLarge,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Saved",
                          style: TextStyle(
                            color: Color(0xff616161),
                            fontSize: 14,
                          ),
                        ),

                        Container(
                          margin: const EdgeInsets.only(top: 3, bottom: 6),
                          child: Text(
                            formatter.format(
                              widget.goalData["totalGoal"],
                            ), //====================================0
                            style: context.exdisplayMedium,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          "Remain",
                          style: TextStyle(
                            color: Color(0xff616161),
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 3, bottom: 6),
                          child: Text(
                            formatter.format(
                              widget.goalData["amountGoal"] -
                                  widget.goalData["totalGoal"],
                            ),

                            style: context.exdisplayMedium,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                //=======================================================================================line
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  child: LinearPercentIndicator(
                    lineHeight: 18.0,
                    center: Text(
                      "${line > 1
                          ? 100
                          : line < 0
                          ? 0
                          : (formatter.format(line * 100)).toString()}%", // (line * 100).toStringAsFixed(2)

                      style: const TextStyle(
                        fontSize: 12.0,
                        color: Colors.white,
                      ),
                    ),
                    percent: line > 1
                        ? 1
                        : line < 0
                        ? 0
                        : line,
                    barRadius: const Radius.circular(5),
                    progressColor: Color(widget.goalData["colorGoal"]),
                    backgroundColor: context.exsurfaceContainer,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const SizedBox(
                      width: 110,
                      child: Text(
                        "Amount",
                        style: TextStyle(
                          color: Color(0xff616161),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Text(
                      formatter.format(widget.goalData["amountGoal"]),
                      style: context.exlabelSmall,
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 110,
                      child: Text(
                        "Goal date",
                        style: TextStyle(
                          color: Color(0xff616161),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dateWidget2(
                            DateTime.parse(widget.goalData["targetDate"]),
                          ),
                          style: context.exlabelSmall,
                        ),
                        Text(
                          goalDate > 0
                              ? "$goalDate days left"
                              : goalDate == 0
                              ? "Ends today"
                              : "Ended ${goalDate.abs()} days ago",
                          style: TextStyle(
                            color: goalDate > 0
                                ? const Color(0xff616161)
                                : goalDate == 0
                                ? const Color(0xFFFF9800)
                                : const Color(0xFFF44336),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                widget.goalData["status"] == "ONGOING"
                    ? Row(
                        children: [
                          //-----------------------------------------------------------(ACHIEVE)
                          widget.goalData["totalGoal"] >=
                                  widget.goalData["amountGoal"]
                              ? buttonDepositWithdrawAchieve(
                                  () async {
                                    if (!mounted) return;
                                    String? idDAta = await showDialog(
                                      context: context,
                                      builder: (context) {
                                        loadAccounts();
                                        return StatefulBuilder(
                                          builder: (context, reseush) {
                                            return SimpleDialog(
                                              title: const Text(
                                                "Choose Account",
                                              ),
                                              children: [
                                                SizedBox(
                                                  width: double.maxFinite,
                                                  child: ListView(
                                                    shrinkWrap: true,
                                                    physics:
                                                        const ClampingScrollPhysics(),
                                                    children: [
                                                      if (data == null ||
                                                          data!.isEmpty) ...[
                                                        Container(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                20,
                                                              ),
                                                          margin:
                                                              const EdgeInsets.all(
                                                                20,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: const Color(
                                                              0xffBDBDBD,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  20,
                                                                ),
                                                          ),
                                                          width: 100,
                                                          child: Column(
                                                            children: [
                                                              Image.asset(
                                                                "images/no_data.png",
                                                                height: 80,
                                                              ),
                                                              const SizedBox(
                                                                height: 10,
                                                              ),
                                                              const Text(
                                                                "Please add Account ?",
                                                                style: TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ] else
                                                        ...data!.reversed.expand((
                                                          e,
                                                        ) {
                                                          String currency =
                                                              e["Currency"];
                                                          List accounts =
                                                              e["Account"];

                                                          return accounts.map((
                                                            accountData,
                                                          ) {
                                                            return InkWell(
                                                              onTap: () {
                                                                Navigator.pop(
                                                                  context,
                                                                  accountData["id"],
                                                                );
                                                                messengerBar(
                                                                  context,
                                                                  "The goal was successfully achieved in the ( ${accountData["Name_Account"]} ) and Saved to Achieve",
                                                                  Icons
                                                                      .emoji_events,
                                                                  1,
                                                                );
                                                              },
                                                              child: Container(
                                                                padding:
                                                                    const EdgeInsets.all(
                                                                      10,
                                                                    ),
                                                                margin:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          5,
                                                                    ),
                                                                child: Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Container(
                                                                      width: 40,
                                                                      height:
                                                                          40,
                                                                      margin: const EdgeInsets.only(
                                                                        right:
                                                                            10,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        color: Color(
                                                                          accountData["Color_Sub"],
                                                                        ),
                                                                      ),
                                                                      child: const Icon(
                                                                        Icons
                                                                            .star,
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child: Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children: [
                                                                          Text(
                                                                            accountData["Name_Account"],
                                                                            maxLines:
                                                                                1,
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            style:
                                                                                context.exbodySmall,
                                                                          ),
                                                                          const SizedBox(
                                                                            height:
                                                                                5,
                                                                          ),
                                                                          FittedBox(
                                                                            fit:
                                                                                BoxFit.scaleDown,
                                                                            alignment:
                                                                                Alignment.centerLeft,
                                                                            child: Text(
                                                                              "$currency ${formatter.format(accountData["Amount"])}",
                                                                              maxLines: 1,
                                                                              style: context.exheadlineSmall,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            );
                                                          });
                                                        }),
                                                      InkWell(
                                                        onTap: () async {
                                                          await Navigator.of(
                                                            context,
                                                          ).push(
                                                            MaterialPageRoute(
                                                              builder: (context) =>
                                                                  const AddAcount(),
                                                            ),
                                                          );
                                                          await loadAccounts();
                                                          reseush(() {});
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                10,
                                                              ),
                                                          margin:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 5,
                                                              ),
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Container(
                                                                width: 40,
                                                                height: 40,
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 10,
                                                                    ),
                                                                decoration: const BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Colors
                                                                      .grey,
                                                                ),
                                                                child:
                                                                    const Icon(
                                                                      Icons.add,
                                                                    ),
                                                              ),
                                                              Text(
                                                                "Add Account",

                                                                style: context
                                                                    .exbodySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      //----------------------------------------------------------------------------
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    );
                                    if (!mounted) return;
                                    if (idDAta != null) {
                                      await saveTransactionsWallet(idDAta);
                                    }
                                  },
                                  "ACHIEVE",
                                  "images/achieve.png",
                                  Color(widget.goalData["colorGoal"]),
                                )
                              :
                                //-----------------------------------------------------------(DEPOSIT)-------------------------
                                buttonDepositWithdrawAchieve(
                                  () async {
                                    String? result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            KeyboardAddAccount(
                                              nameTitle: "DEPOSIT",
                                              numOperation: 1,
                                              disableRecordIcon: false,
                                              formatnum: true,
                                              numBack: "0",
                                            ),
                                      ),
                                    );
                                    if (result != null) {
                                      double resultdeposite = double.parse(
                                        result,
                                      );
                                      await addDeposite(
                                        resultdeposite,
                                        "Deposit",
                                      );
                                      if (context.mounted) {
                                        messengerBar(
                                          context,
                                          "Deposit added successfully",
                                          Icons.arrow_upward,
                                          1,
                                        );
                                      }
                                    }
                                  },
                                  "DEPOSIT",
                                  "images/deposit.png",
                                  Color(widget.goalData["colorGoal"]),
                                ), //--------------------------------------------------------(WITHDRAW)

                          buttonDepositWithdrawAchieve(
                            () async {
                              String? result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const KeyboardAddAccount(
                                        nameTitle: "WITHDRAW",
                                        numOperation: -1,
                                        disableRecordIcon: false,
                                        formatnum: true,
                                        numBack: "0",
                                      ),
                                ),
                              );
                              if (result != null) {
                                double resultdeposite = double.parse(result);
                                await addDeposite(-resultdeposite, "Withdraw");
                                if (context.mounted) {
                                  messengerBar(
                                    context,
                                    "Withdraw added successfully",
                                    Icons.arrow_downward,
                                    1,
                                  );
                                }
                                setState(() {});
                              }
                            },
                            "WITHDRAW",
                            "images/withdraw.png",
                            Color(widget.goalData["colorGoal"]),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          //=======================================
          ...subData(),
        ],
      ),
    );
  }
}
