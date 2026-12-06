import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/budget/addbudget.dart';
import 'package:wallet/budget/pagebudget.dart';
import 'package:wallet/theme/extension.dart';

class StatusBudget extends StatefulWidget {
  const StatusBudget({super.key});

  @override
  State<StatusBudget> createState() => _StatusBudgetState();
}

class _StatusBudgetState extends State<StatusBudget> {
  @override
  void initState() {
    super.initState();
    loadingData();
  }

  Map? setting;
  List? data;
  bool loading = true;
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

      if (data != null && data!.isNotEmpty) {
        idData = data![0]["Account"][0]["id"];
        namewallet = data![0]["Account"][0]["Name_Account"];
        budgetData = data![0]["Account"][0]["Budget"];
        transactionsData = data![0]["Account"][0]["transactions"];
        currency = data![0]["Currency"];
        if (setting!["saveId"] != null) {
          for (var dat in data!) {
            List account = dat["Account"];
            currency = dat["Currency"];
            for (var acco in account) {
              if (acco["id"] == setting!["saveId"]) {
                idData = acco["id"];
                namewallet = acco["Name_Account"];
                if (acco["Budget"] != null && acco["Budget"] != []) {
                  budgetData = acco["Budget"];
                } else {
                  acco["Budget"] = [];
                }
                if (acco["transactions"] != null &&
                    acco["transactions"] != []) {
                  transactionsData = acco["transactions"];
                } else {
                  acco["transactions"] = [];
                }
                loading = false;
                break;
              }
            }
          }
        }
      }
      loading = false;
      setState(() {});
    } catch (e) {
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget"),
        actions: [
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF6C4BC4),
              foregroundColor: const Color(0xffffffff),
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddBudget(idWallet: idData),
                ),
              );
              await loadingData();
            },
            icon: const Icon(Icons.add),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : (data == null || budgetData.isEmpty || budgetData == [])
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.account_balance_wallet_outlined,
                      size: 80,
                      color: Color(0xffBDBDBD),
                    ),
                    const SizedBox(height: 16),

                    // 2. Main Headline
                    const Text(
                      'No budgets yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap the (+) button at the top right to create your first budget plan.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xff757575)),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: periodsOrder.length,
              itemBuilder: (context, index) {
                String periodsListString = periodsOrder[index];
                List data = budgetData
                    .where(
                      (element) =>
                          element["Period_Budget"] == periodsListString,
                    )
                    .toList();

                double totalX = 0;
                double totalTransX = 0;

                for (var d in data) {
                  totalX += d["Amount_Budget"];
                  final result = calData(d, transactionsData);
                  totalTransX += result.$2;
                }

                if (data.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 70,
                      decoration: BoxDecoration(
                        color: context.exprimaryContainer,
                        border: Border.symmetric(
                          horizontal: BorderSide(
                            width: 1,
                            color: context.exshadow,
                          ),
                        ),
                      ),
                      child: Material(
                        color: const Color(0x00000000),
                        child: InkWell(
                          onTap: () {
                            //  print(data);
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(5),
                                margin: const EdgeInsetsDirectional.all(10),
                                decoration: BoxDecoration(
                                  color: context.exsurface,
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Text(
                                  periodsListString,
                                  style: context.ebodyLarge,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "${dateWidget4(dateTimeManageStart(periodsListString))} - ${dateWidget3(dateTimeManageEnd(periodsListString))}",
                                    style: context.exdisplayMedium,
                                  ),
                                  const SizedBox(height: 5),
                                  blurAmount(
                                    Text(
                                      "Total Spent :  $currency ${formatter.format(-totalTransX)}",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: context.exsurfaceTint,
                                      ),
                                    ),
                                    context,
                                  ),
                                  const SizedBox(height: 5),
                                  totalTransX + totalX < 0
                                      ? blurAmount(
                                          Text(
                                            "OverSpent this ${periodsListString.substring(0, periodsListString.length - 2)} : $currency ${formatter.format(totalTransX + totalX)}",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.red,
                                            ),
                                          ),
                                          context,
                                        )
                                      : blurAmount(
                                          Text(
                                            "Left this ${periodsListString.substring(0, periodsListString.length - 2)} : $currency ${formatter.format(totalTransX + totalX)}",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: context.exsurfaceTint,
                                            ),
                                          ),
                                          context,
                                        ),
                                ],
                              ),

                              const Spacer(),
                              const Icon(
                                Icons.chevron_right,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    ...data.map((e) {
                      double totalbudget = 0;
                      final result = calData(e, transactionsData);
                      totalbudget = result.$2;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        color: context.exprimaryContainer,
                        child: Material(
                          color: const Color(0x00000000),
                          child: InkWell(
                            onTap: () async {
                              bool? delete = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Pagebudget(
                                    transactionsDataResive: transactionsData,
                                    budgetDataResive: e,
                                    currency: currency!,
                                    namewallet: namewallet!,
                                    idWallet: idData!,
                                  ),
                                ),
                              );
                              if (delete != null && context.mounted) {
                                await removeBudget(e["id_Budget"], idData!);
                              }
                              await loadingData();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: context.exonPrimaryContainer,
                                border: Border.symmetric(
                                  horizontal: BorderSide(
                                    color: Color(e["Color_Budget"]),
                                  ),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    e["Name_Budget"],
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  textC(
                                    "${dateWidget4(dateTimeManageStart(periodsListString))} - ${dateWidget3(dateTimeManageEnd(periodsListString))}",
                                    context.exsurfaceTint,
                                  ),

                                  const SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          textC("Spent", context.exsurfaceTint),

                                          blurAmount(
                                            textC(
                                              "$currency ${formatter.format(-totalbudget)}",
                                              context.exsecondaryContainer,
                                            ),
                                            context,
                                          ),
                                        ],
                                      ),

                                      -totalbudget > e["Amount_Budget"]
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                textC(
                                                  "OverSpent",
                                                  const Color(0xffF44336),
                                                ),
                                                blurAmount(
                                                  textC(
                                                    "$currency ${formatter.format(e["Amount_Budget"] + totalbudget)}",
                                                    const Color(0xffF44336),
                                                  ),
                                                  context,
                                                ),
                                              ],
                                            )
                                          : Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                textC(
                                                  "Left",
                                                  context.exsurfaceTint,
                                                ),
                                                blurAmount(
                                                  textC(
                                                    "$currency ${formatter.format(e["Amount_Budget"] + totalbudget)}",
                                                    context
                                                        .exsecondaryContainer,
                                                  ),
                                                  context,
                                                ),
                                              ],
                                            ),
                                    ],
                                  ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 5,
                                    ),
                                    child: LinearPercentIndicator(
                                      lineHeight: 20.0,
                                      center: Text(
                                        "${formatter.format((-totalbudget / e["Amount_Budget"]) * 100)}%", //  "${formatter.format((-tatalbudget / widget.budgetDataResive["Amount_Budget"]) * 100)}%",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      percent: -totalbudget > e["Amount_Budget"]
                                          ? e["Amount_Budget"] / -totalbudget
                                          : -totalbudget / e["Amount_Budget"],
                                      barRadius: Radius.circular(5),
                                      progressColor: Color(e["Color_Budget"]),
                                      backgroundColor:
                                          -totalbudget > e["Amount_Budget"]
                                          ? const Color(0xffF44336)
                                          : context.exsurfaceContainer,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 40),
                  ],
                );
              },
            ),
    );
  }
}
