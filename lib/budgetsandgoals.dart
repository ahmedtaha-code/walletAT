import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/budget/addBudget.dart';
import 'package:wallet/budget/pagebudget.dart';
import 'package:wallet/budget/statusg/status_budget.dart';
import 'package:wallet/goal/addgoal.dart';
import 'package:wallet/goal/pagegoal.dart';
import 'package:wallet/goal/status/status_goal.dart';
import 'package:wallet/theme/extension.dart';

class Budgetsandgoals extends StatefulWidget {
  final TabController tabController;
  const Budgetsandgoals({super.key, required this.tabController});

  @override
  State<Budgetsandgoals> createState() => _BudgetsandgoalsState();
}

class _BudgetsandgoalsState extends State<Budgetsandgoals> {
  @override
  void initState() {
    super.initState();
    // loadingData();
    widget.tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() async {
    if (widget.tabController.index == 1 &&
        !widget.tabController.indexIsChanging) {
      await loadingData();
    }
  }

  @override
  void dispose() {
    widget.tabController.removeListener(_handleTabSelection);
    super.dispose();
  }

  Map? setting;
  List? data;
  bool loadingGoal = true;
  bool loadingBudge = true;
  List ongoingData = [];
  List budgetData = [];
  List transactionsData = [];
  String? currency;
  String? idData;
  String? namewallet;
  final formatter = NumberFormat('#,##0.##');
  int countGoal = 0;
  int countAchieve = 0;
  Future<void> loadingData() async {
    try {
      setting = await getSetting();
      data = await getData();
      if (setting != null && setting!.isNotEmpty) {
        var goalList = setting!["goal"];
        if (goalList != null && goalList is List && goalList.isNotEmpty) {
          ongoingData = goalList
              .where(
                (element) => element != null && element["status"] == "ONGOING",
              )
              .toList()
              .reversed
              .toList();
          countGoal = ongoingData.length;
          countAchieve = goalList
              .where(
                (element) => element != null && element["status"] == "ACHIEVE",
              )
              .length;
          loadingGoal = false;
        } else {
          loadingGoal = true;
          countGoal = 0;
          countAchieve = 0;
        }
      }

      if (data != null && data!.isNotEmpty) {
        var firstAccount = data![0]["Account"][0];
        idData = firstAccount["id"];
        namewallet = firstAccount["Name_Account"];

        budgetData =
            (firstAccount["Budget"] != null && firstAccount["Budget"] is List)
            ? firstAccount["Budget"]
            : [];

        transactionsData =
            (firstAccount["transactions"] != null &&
                firstAccount["transactions"] is List)
            ? firstAccount["transactions"]
            : [];

        currency = data![0]["Currency"];
        if (setting != null && setting!["saveId"] != null) {
          for (var dat in data!) {
            List account = dat["Account"] ?? [];
            currency = dat["Currency"];
            for (var acco in account) {
              if (acco["id"] == setting!["saveId"]) {
                idData = acco["id"];
                namewallet = acco["Name_Account"];
                budgetData = (acco["Budget"] != null && acco["Budget"] is List)
                    ? acco["Budget"]
                    : [];
                acco["Budget"] = budgetData;
                transactionsData =
                    (acco["transactions"] != null &&
                        acco["transactions"] is List)
                    ? acco["transactions"]
                    : [];
                acco["transactions"] = transactionsData;
                break;
              }
            }
          }
        }
      }
      setState(() {});
    } catch (e) {
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    }
    loadingBudge = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loadingBudge
          ? const Center(child: CircularProgressIndicator())
          : data == null || data!.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    noData2(
                      context,
                      Icons.account_balance_wallet_outlined,
                      "No Account Added Yet",
                      "Please add a financial account first to set your budgets and goals.",
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text(
                        "Go to Accounts",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        widget.tabController.animateTo(0);
                      },
                    ),
                  ],
                ),
              ),
            )
          //==============================================================
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),

              children: [
                const SizedBox(height: 20),

                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                    left: 10,
                    right: 10,
                  ),
                  decoration: BoxDecoration(
                    color: context.exprimaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      (countGoal != 0 || countAchieve != 0)
                          ? InkWell(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const StatusGoal(indexNUm: 0),
                                  ),
                                );
                                await loadingData();
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                ),
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.asset(
                                        Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? "images/goal_homeDarkMode.png"
                                            : 'images/goal_home.jpg',
                                        height: 100,
                                        width: double.infinity,
                                        fit: BoxFit.fitWidth,
                                      ),
                                    ),
                                    Positioned(
                                      top: 25,
                                      left: 10,
                                      right: 5,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          ColorFiltered(
                                            colorFilter: ColorFilter.mode(
                                              context.exsurfaceTint,
                                              BlendMode.srcIn,
                                            ),
                                            child: Image.asset(
                                              "images/target.png",
                                              height: 30,
                                              width: 30,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Your Goals",
                                                style: TextStyle(
                                                  color: context.exsurfaceTint,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                "keep going,you're doing great!",
                                                style: TextStyle(
                                                  color: context.exsurfaceTint,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const Spacer(),
                                          Icon(
                                            Icons.chevron_right,
                                            color: context.exsurfaceTint,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Row(
                          children: [
                            countGoal != 0
                                ? countNum(
                                    "$countGoal",
                                    const Color(0xFF9C27B0),
                                    "images/target.png",
                                    "Total Goals",
                                    () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const StatusGoal(indexNUm: 0),
                                        ),
                                      );
                                      await loadingData();
                                    },
                                  )
                                : const SizedBox.shrink(),
                            countAchieve != 0
                                ? countNum(
                                    "$countAchieve",
                                    const Color(0xFF009688),
                                    "images/achieve_line.png",
                                    "On Track",
                                    () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const StatusGoal(indexNUm: 1),
                                        ),
                                      );
                                      await loadingData();
                                    },
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ),
                      loadingGoal
                          ? addBudgetsOrGoalsNewFirstTime(
                              "Add Goal",
                              context,
                              () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Addgoal(),
                                  ),
                                );
                                await loadingData();
                              },
                            )
                          : Column(
                              children: [
                                const SizedBox(height: 10),
                                ...ongoingData.map((value) {
                                  double line =
                                      value["totalGoal"] / value["amountGoal"];
                                  return Container(
                                    margin: const EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      bottom: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: context.exsecondary,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 5,
                                          color: context.exshadow,
                                          offset: const Offset(0, 0),
                                          blurStyle: BlurStyle.normal,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Material(
                                      color: const Color(0x00000000),
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(20),
                                        onTap: () async {
                                          bool? delete = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  PageGoal(goalData: value),
                                            ),
                                          );
                                          if (delete == true &&
                                              delete != null) {
                                            await removeGoal(value["idGoal"]);
                                          }
                                          await loadingData();
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(15),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // blurAmount(
                                                    Text(
                                                      value["nameGoal"],
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style:
                                                          context.extitleMedium,
                                                    ),
                                                    FittedBox(
                                                      child: blurAmount(
                                                        Text(
                                                          " ${formatter.format(value["totalGoal"])} out of ${formatter.format(value["amountGoal"])} ",

                                                          style: context
                                                              .exheadlineSmall,
                                                        ),

                                                        context,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              CircularPercentIndicator(
                                                radius: 26.0,
                                                lineWidth: 4.0,
                                                percent: line > 1
                                                    ? 1
                                                    : line < 0
                                                    ? 0
                                                    : line,
                                                center: Text(
                                                  "${line > 1
                                                      ? 100
                                                      : line < 0
                                                      ? 0
                                                      : (formatter.format(line * 100)).toString()}%",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Color(
                                                      value["colorGoal"],
                                                    ),
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                progressColor: Color(
                                                  value["colorGoal"],
                                                ),
                                                backgroundColor:
                                                    context.exsurfaceContainer,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                                const SizedBox(height: 5),

                                ///------------------------------------------------------------------add Goal
                                addGoalmini(
                                  context,
                                  () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const Addgoal(),
                                      ),
                                    );
                                    await loadingData();
                                  },
                                  "Add Goal",
                                  "Set a new goal and achieve your dreams",
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
                loadingBudge == true
                    ? const Center(child: CircularProgressIndicator())
                    : budgetData.isEmpty
                    ? Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.symmetric(horizontal: 120),
                        color: context.exprimaryContainer,
                        child: addBudgetsOrGoalsNewFirstTime(
                          "Add Budget",
                          context,
                          () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddBudget(idWallet: idData),
                              ),
                            );
                            await loadingData();
                          },
                        ),
                      )
                    : Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        color: context.exprimaryContainer,
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const StatusBudget(),
                                  ),
                                );
                                await loadingData();
                              },
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    child: Image.asset(
                                      Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? "images/budgetImgDarkMode.png"
                                          : 'images/budgetImg.jpg',
                                      height: 100,
                                      width: double.infinity,
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ),
                                  Positioned(
                                    top: 25,
                                    left: 10,
                                    right: 5,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        ColorFiltered(
                                          colorFilter: ColorFilter.mode(
                                            context.exsurfaceTint,
                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            "images/calculation.png",
                                            height: 40,
                                            width: 40,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Your Budget",
                                              style: TextStyle(
                                                color: context.exsurfaceTint,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              "Control your spending",
                                              style: TextStyle(
                                                color: context.exsurfaceTint,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Row(
                                          children: [
                                            Text(
                                              "${budgetData.length} Budget",
                                              style: TextStyle(
                                                color: context.exsurfaceTint,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Icon(
                                              Icons.chevron_right,
                                              color: context.exsurfaceTint,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),

                            ///------------------------------------------------------------------add Budget
                            Column(
                              children: [
                                //---------------------------- map forloop
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: periodsOrder.length,
                                  itemBuilder: (context, index) {
                                    String periodsListString =
                                        periodsOrder[index];
                                    List data = budgetData
                                        .where(
                                          (element) =>
                                              element["Period_Budget"] ==
                                              periodsListString,
                                        )
                                        .toList();
                                    if (data.isEmpty) {
                                      return const SizedBox.shrink();
                                    }
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                            horizontal: 10,
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                periodsListString,
                                                style: context.ebodyLarge,
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 5,
                                                      horizontal: 10,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: context.exshadow,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  "${dateWidget4(dateTimeManageStart(periodsListString))} - ${dateWidget3(dateTimeManageEnd(periodsListString))}",
                                                  style:
                                                      context.exdisplayMedium,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        ...data.map((e) {
                                          double totalbudget = 0;
                                          final result = calData(
                                            e,
                                            transactionsData,
                                          );
                                          totalbudget = result.$2;
                                          return Card(
                                            // elevation: 0,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Material(
                                                color: const Color(0x00000000),
                                                child: InkWell(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  onTap: () async {
                                                    bool?
                                                    delete = await Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            Pagebudget(
                                                              transactionsDataResive:
                                                                  transactionsData,
                                                              budgetDataResive:
                                                                  e,
                                                              currency:
                                                                  currency!,
                                                              namewallet:
                                                                  namewallet!,
                                                              idWallet: idData!,
                                                            ),
                                                      ),
                                                    );
                                                    if (delete != null &&
                                                        context.mounted) {
                                                      await removeBudget(
                                                        e["id_Budget"],
                                                        idData!,
                                                      );
                                                    }
                                                    await loadingData();
                                                  },
                                                  child: ListTile(
                                                    contentPadding:
                                                        const EdgeInsets.only(
                                                          left: 10,
                                                        ),
                                                    horizontalTitleGap: 0,
                                                    leading: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: 50,
                                                      width: 50,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color:
                                                            Color(
                                                              e["Color_Budget"],
                                                            ).withValues(
                                                              alpha: 0.9,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        (e["Name_Budget"])
                                                            .substring(0, 1)
                                                            .toUpperCase(),
                                                        style: const TextStyle(
                                                          fontSize: 25,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                    title: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          margin:
                                                              const EdgeInsets.only(
                                                                left: 10,
                                                              ),
                                                          child: Text(
                                                            e["Name_Budget"],
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: context
                                                                .extitleMedium,
                                                          ),
                                                        ),
                                                        Container(
                                                          margin:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 5,
                                                              ),
                                                          child: LinearPercentIndicator(
                                                            lineHeight: 10.0,
                                                            percent:
                                                                -totalbudget >
                                                                    e["Amount_Budget"]
                                                                ? e["Amount_Budget"] /
                                                                      -totalbudget
                                                                : -totalbudget /
                                                                      e["Amount_Budget"],
                                                            barRadius:
                                                                const Radius.circular(
                                                                  5,
                                                                ),
                                                            progressColor: Color(
                                                              e["Color_Budget"],
                                                            ),
                                                            backgroundColor:
                                                                -totalbudget >
                                                                    e["Amount_Budget"]
                                                                ? const Color(
                                                                    0xFFF44336,
                                                                  )
                                                                : context
                                                                      .exsurfaceContainer,
                                                          ),
                                                        ),

                                                        Container(
                                                          margin:
                                                              const EdgeInsets.only(
                                                                left: 10,
                                                              ),
                                                          height: 19,
                                                          child: FittedBox(
                                                            alignment:
                                                                AlignmentGeometry
                                                                    .centerRight,
                                                            child:
                                                                -totalbudget >
                                                                    e["Amount_Budget"]
                                                                ? Text(
                                                                    "!  OverSpent $currency ${formatter.format(e["Amount_Budget"] + totalbudget)}",
                                                                    style: TextStyle(
                                                                      color: const Color(
                                                                        0xFFF44336,
                                                                      ),
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  )
                                                                : blurAmount(
                                                                    Text(
                                                                      "Remain $currency ${formatter.format(e["Amount_Budget"] + totalbudget)}",
                                                                      style: TextStyle(
                                                                        color: const Color(
                                                                          0xFF757575,
                                                                        ),
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                    context,
                                                                  ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    trailing: const Icon(
                                                      Icons.chevron_right,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                      ],
                                    );
                                  },
                                ),
                                const SizedBox(height: 10),
                                addGoalmini(
                                  context,
                                  () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            AddBudget(idWallet: idData),
                                      ),
                                    );
                                    await loadingData();
                                  },
                                  "Add Budget",
                                  "Create a new budget and control your spending",
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
              ],
            ),
    );
  }
}
