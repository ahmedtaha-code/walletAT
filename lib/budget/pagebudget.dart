import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/budget/addbudget.dart';
import 'package:wallet/details_category.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/theme/extension.dart';

class Pagebudget extends StatefulWidget {
  final List transactionsDataResive;
  final Map budgetDataResive;
  final String currency;
  final String namewallet;
  final String idWallet;
  const Pagebudget({
    super.key,
    required this.transactionsDataResive,
    required this.budgetDataResive,
    required this.currency,
    required this.namewallet,
    required this.idWallet,
  });

  @override
  State<Pagebudget> createState() => _PagebudgetState();
}

class _PagebudgetState extends State<Pagebudget> {
  @override
  void initState() {
    super.initState();
    loading(widget.budgetDataResive, widget.transactionsDataResive);
  }

  void loading(Map mapNew, List listNew) {
    final result = calData(mapNew, listNew);
    compiareDateTrans = result.$1;
    tatalbudget = result.$2;
    startDate = dateTimeManageStart(widget.budgetDataResive["Period_Budget"]);
    endDate = dateTimeManageEnd(widget.budgetDataResive["Period_Budget"]);
  }

  DateTime? startDate;
  DateTime? endDate;
  DateTime now = DateTime.now();
  List compiareDateTrans = [];
  double rocommended() {
    double result = tatalbudget + widget.budgetDataResive["Amount_Budget"];
    if (result > 0) {
      return result / 7;
    } else {
      return 0;
    }
  }

  final formatter = NumberFormat('#,##0.##');
  double tatalbudget = 0;

  String daysCount() {
    final daysCount = dateTimeManageEnd(
      widget.budgetDataResive["Period_Budget"],
    ).difference(now).inDays.toString();
    return daysCount;
  }

  double maxXX() {
    double tt =
        (dateTimeManageEnd(widget.budgetDataResive["Period_Budget"])
                .difference(
                  dateTimeManageStart(widget.budgetDataResive["Period_Budget"]),
                )
                .inDays)
            .toDouble();
    return tt;
  }

  @override
  Widget build(BuildContext context) {
    double calCount = 0;
    double lastday = 0;
    double yFrist = (-tatalbudget * 1.2) / 6;
    double ySecound = (widget.budgetDataResive["Amount_Budget"] * 1.2) / 6;
    String maxFormattedTextFrist = (formatter.format(yFrist));
    double dynamicReservedSizeFrist = (maxFormattedTextFrist.length * 9) + 10;
    String maxFormattedTextSecound = (formatter.format(ySecound));
    double dynamicReservedSizeSecound =
        (maxFormattedTextSecound.length * 9) + 10;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              bool? editDeleteAndMove = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddBudget(
                    idWallet: widget.idWallet,
                    editBudget: widget.budgetDataResive,
                  ),
                ),
              );

              if (editDeleteAndMove != null &&
                  editDeleteAndMove == true &&
                  context.mounted) {
                Navigator.pop(context);
              } else {
                List data = await getData();
                bool stoploop = false;
                for (var dataEdit in data) {
                  for (var accountEdit in dataEdit["Account"]) {
                    if (accountEdit["id"] == widget.idWallet) {
                      for (var bugEdit in accountEdit["Budget"]) {
                        if (bugEdit["id_Budget"] ==
                            widget.budgetDataResive["id_Budget"]) {
                          widget.budgetDataResive.clear();
                          widget.budgetDataResive.addAll(bugEdit);
                          stoploop = true;
                          break;
                        }
                      }
                    }
                    if (stoploop) break;
                  }
                  if (stoploop) break;
                }
                setState(() {});
              }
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
                      "Do you really want to delete this budget ?",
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
                  "Budget Deleted successfully",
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
            margin: const EdgeInsets.only(
              top: 10,
              bottom: 10,
              left: 5,
              right: 5,
            ),
            padding: const EdgeInsets.only(
              top: 15,
              bottom: 15,
              right: 10,
              left: 10,
            ),
            decoration: BoxDecoration(
              color: context.exprimaryContainer,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.extertiary),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Color(
                          widget.budgetDataResive["Color_Budget"],
                        ).withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.wallet),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.budgetDataResive["Name_Budget"],
                        style: const TextStyle(fontSize: 30),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                Divider(color: context.exonTertiary, thickness: 2),
                const SizedBox(height: 10),

                LinearPercentIndicator(
                  lineHeight: 20.0,
                  percent:
                      -tatalbudget > widget.budgetDataResive["Amount_Budget"]
                      ? widget.budgetDataResive["Amount_Budget"] / -tatalbudget
                      : -tatalbudget / widget.budgetDataResive["Amount_Budget"],

                  barRadius: const Radius.circular(5),
                  progressBorderColor: const Color(0xff4CAF50),
                  center: Text(
                    "${formatter.format((-tatalbudget / widget.budgetDataResive["Amount_Budget"]) * 100)}%",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  progressColor: Color(widget.budgetDataResive["Color_Budget"]),
                  backgroundColor:
                      -tatalbudget > widget.budgetDataResive["Amount_Budget"]
                      ? const Color(0xffF44336)
                      : context.exsurfaceContainer,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    budgetBar(
                      const Color(0xFF2196F3),
                      context.exsurfaceTint,
                      "Spent",
                      widget.currency,
                      formatter.format(-tatalbudget),
                      "images/wallet.png",
                      context,
                    ),
                    -tatalbudget > widget.budgetDataResive["Amount_Budget"]
                        ? budgetBar(
                            const Color(0xffF44336),
                            const Color(0xffF44336),
                            "OverSpent",
                            widget.currency,
                            formatter.format(
                              widget.budgetDataResive["Amount_Budget"] +
                                  tatalbudget,
                            ),
                            "images/warning.png",
                            context,
                          )
                        : budgetBar(
                            const Color(0xff4CAF50),
                            context.exsurfaceTint,
                            "Left",
                            widget.currency,
                            formatter.format(
                              widget.budgetDataResive["Amount_Budget"] +
                                  tatalbudget,
                            ),
                            "images/budget.png",
                            context,
                          ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
            padding: const EdgeInsets.only(
              top: 15,
              bottom: 15,
              right: 10,
              left: 10,
            ),
            decoration: BoxDecoration(
              color: context.exprimaryContainer,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.extertiary),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.local_offer_outlined, color: Colors.grey),
                    const SizedBox(width: 10),
                    const SizedBox(
                      width: 80,
                      child: Text(
                        "Category",
                        style: TextStyle(
                          color: Color(0xff616161),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.budgetDataResive["check_All"] == true
                            ? "All"
                            : widget.budgetDataResive["Category_Budget"].entries
                                  .map((e) {
                                    return e.value["subcategories"].map((sub) {
                                      return sub["name"];
                                    });
                                  })
                                  .join(" , "),
                        style: context.exlabelSmall,
                      ),
                    ),
                  ],
                ),
                Divider(color: context.exonTertiary, thickness: 2),
                Row(
                  children: [
                    const Icon(Icons.fact_check_outlined, color: Colors.grey),
                    const SizedBox(width: 10),
                    const SizedBox(
                      width: 80,
                      child: Text(
                        "Budget",
                        style: TextStyle(
                          color: Color(0xff616161),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    blurAmount(
                      Text(
                        "${widget.currency} ${formatter.format(widget.budgetDataResive["Amount_Budget"])}",
                        style: context.exlabelSmall,
                      ),
                      context,
                    ),
                  ],
                ),
                Divider(color: context.exonTertiary, thickness: 2),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 10),
                    const SizedBox(
                      width: 80,
                      child: Text(
                        "Period",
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
                          "${(widget.budgetDataResive["Period_Budget"] == "Yearly" || widget.budgetDataResive["Period_Budget"] == "Quarterly") ? dateWidget4(startDate!) : dateWidget5(startDate!)} - ${dateWidget3(endDate!)}",
                          style: context.exdisplayMedium,
                        ),
                        const SizedBox(height: 10),

                        Text(
                          "${daysCount()} days left",
                          style: context.exlabelLarge,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
            padding: const EdgeInsets.only(
              top: 15,
              bottom: 15,
              right: 10,
              left: 10,
            ),
            decoration: BoxDecoration(
              color: context.exprimaryContainer,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.extertiary),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.bar_chart, color: Colors.blue, size: 25),
                    const SizedBox(width: 10),
                    Text("Spending OverView", style: context.exlabelSmall),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: context.exshadow,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${widget.budgetDataResive["Period_Budget"]}",
                        style: context.exdisplayMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                blurAmount(
                  AspectRatio(
                    aspectRatio: 2,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          drawVerticalLine: false,
                          show: true,
                          horizontalInterval:
                              -tatalbudget >
                                  widget.budgetDataResive["Amount_Budget"]
                              ? yFrist
                              : ySecound,
                        ), // الخطوط
                        //--------------------------------------------------------
                        titlesData: FlTitlesData(
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              reservedSize: 15,
                              showTitles: true,
                              interval: 100, //------------------------space
                              getTitlesWidget: (value, meta) {
                                double start = startDate!.day.toDouble();
                                return Text(
                                  value == start
                                      ? "         ${startDate!.day}/${startDate!.month}"
                                      : "${endDate!.day}/${endDate!.month}        ",
                                  style: context.exdisplayMedium,
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              minIncluded: true,
                              maxIncluded: true,
                              interval:
                                  -tatalbudget >
                                      widget.budgetDataResive["Amount_Budget"]
                                  ? yFrist
                                  : ySecound,
                              reservedSize:
                                  -tatalbudget >
                                      widget.budgetDataResive["Amount_Budget"]
                                  ? dynamicReservedSizeFrist
                                  : dynamicReservedSizeSecound,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  formatter.format(value).toString(),
                                  style: context.exdisplayMedium,
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        backgroundColor: context.exonPrimary,
                        //(Date)
                        minX: (dateTimeManageStart(
                          widget.budgetDataResive["Period_Budget"],
                        ).day).toDouble(),
                        maxX:
                            widget.budgetDataResive["Period_Budget"] ==
                                    "Weekly" ||
                                widget.budgetDataResive["Period_Budget"] ==
                                    "Monthly"
                            ? (dateTimeManageEnd(
                                widget.budgetDataResive["Period_Budget"],
                              ).day).toDouble()
                            : maxXX(),
                        minY: 0,
                        maxY:
                            -tatalbudget >
                                widget.budgetDataResive["Amount_Budget"]
                            ? -tatalbudget * 1.2
                            : widget.budgetDataResive["Amount_Budget"] * 1.2,
                        extraLinesData: ExtraLinesData(
                          horizontalLines: [
                            HorizontalLine(
                              label: HorizontalLineLabel(
                                show: true,
                                alignment: Alignment.topRight,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                labelResolver: (p0) =>
                                    "${widget.currency} ${formatter.format(widget.budgetDataResive["Amount_Budget"])}",
                              ),
                              y: widget
                                  .budgetDataResive["Amount_Budget"], //-------------------------here
                              color: const Color(0xffF44336),
                              dashArray: [10, 4],
                              strokeWidth: 2,
                            ),
                          ],
                        ),
                        lineTouchData: LineTouchData(
                          enabled: true,
                          touchTooltipData: LineTouchTooltipData(
                            fitInsideHorizontally: true,
                            fitInsideVertically: true,
                            getTooltipItems: (List<LineBarSpot> touchedSpots) {
                              return touchedSpots.map((spot) {
                                if (spot.barIndex == 1) {
                                  int index = spot.spotIndex.toInt();
                                  if (index >= 0 &&
                                      index < compiareDateTrans.length) {
                                    return LineTooltipItem(
                                      "${dateWidget4(DateTime.parse(compiareDateTrans[index]["Date"]))} \n Total: -${formatter.format(spot.y)}",
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                      textAlign: TextAlign.center,
                                    );
                                  }
                                }
                                return null;
                              }).toList();
                            },
                          ),
                        ),
                        lineBarsData:
                            compiareDateTrans == [] || compiareDateTrans.isEmpty
                            ? [LineChartBarData(spots: [])]
                            : [
                                LineChartBarData(
                                  dotData: const FlDotData(show: false),
                                  color: const Color(0xFF2196F3),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: const Color(
                                      0xFF2196F3,
                                    ).withValues(alpha: 0.2),
                                  ),

                                  spots: [
                                    FlSpot(startDate!.day.toDouble(), 0),
                                    FlSpot(
                                      widget.budgetDataResive["Period_Budget"] ==
                                                  "Weekly" ||
                                              widget.budgetDataResive["Period_Budget"] ==
                                                  "Monthly"
                                          ? DateTime.parse(
                                              compiareDateTrans[0]["Date"],
                                            ).day.toDouble()
                                          : DateTime.parse(
                                                  compiareDateTrans[0]["Date"],
                                                )
                                                .difference(
                                                  dateTimeManageStart(
                                                    widget
                                                        .budgetDataResive["Period_Budget"],
                                                  ),
                                                )
                                                .inDays
                                                .toDouble(),
                                      -compiareDateTrans[0]["Amount_transactions"],
                                    ),
                                  ],
                                ),
                                //========================
                                LineChartBarData(
                                  dotData: const FlDotData(show: true),
                                  isCurved: false,
                                  color: const Color(0xFF2196F3),
                                  isStrokeCapRound: true,
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: const Color(
                                      0xFF2196F3,
                                    ).withValues(alpha: 0.2),
                                  ),
                                  spots: [
                                    ...compiareDateTrans.map((e) {
                                      double dayTrans = 0;
                                      if (widget.budgetDataResive["Period_Budget"] ==
                                              "Weekly" ||
                                          widget.budgetDataResive["Period_Budget"] ==
                                              "Monthly") {
                                        dayTrans = DateTime.parse(
                                          e["Date"],
                                        ).day.toDouble();
                                        lastday = dayTrans;
                                      } else {
                                        dayTrans = DateTime.parse(e["Date"])
                                            .difference(
                                              dateTimeManageStart(
                                                widget
                                                    .budgetDataResive["Period_Budget"],
                                              ),
                                            )
                                            .inDays
                                            .toDouble();
                                        lastday = dayTrans;
                                      }

                                      return FlSpot(
                                        dayTrans,
                                        calCount =
                                            calCount +
                                            -e["Amount_transactions"],
                                      );
                                    }),
                                  ],
                                ),
                                LineChartBarData(
                                  dotData: const FlDotData(show: false),
                                  dashArray: const [10, 3],
                                  color: const Color(0xff424242),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: const Color(
                                      0xff9E9E9E,
                                    ).withValues(alpha: 0.3),
                                  ),
                                  spots: [
                                    FlSpot(lastday, -tatalbudget),

                                    FlSpot(
                                      widget.budgetDataResive["Period_Budget"] ==
                                                  "Weekly" ||
                                              widget.budgetDataResive["Period_Budget"] ==
                                                  "Monthly"
                                          ? (dateTimeManageEnd(
                                              widget
                                                  .budgetDataResive["Period_Budget"],
                                            ).day).toDouble()
                                          : maxXX(),
                                      -tatalbudget,
                                    ),
                                  ],
                                ),
                              ],
                      ),
                    ),
                  ),
                  context,
                ),
                const SizedBox(height: 15),
                Container(
                  //    height: 100,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.lightbulb_outline,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Recommended", style: context.exlabelMedium),
                              const SizedBox(height: 5),
                              blurAmount(
                                Text(
                                  "${widget.currency} ${formatter.format(rocommended())}", //rocommended().toStringAsFixed(2)
                                  style: context.exdisplayMedium,
                                ),
                                context,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(Icons.query_stats, color: Colors.blue),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Average", style: context.exlabelMedium),
                              const SizedBox(height: 5),
                              blurAmount(
                                Text(
                                  "${widget.currency} ${formatter.format(tatalbudget == 0 ? 0 : -tatalbudget)}",
                                  style: context.exdisplayMedium,
                                ),
                                context,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          compiareDateTrans == [] || compiareDateTrans.isEmpty
              ? const SizedBox.shrink()
              : Container(
                  padding: const EdgeInsets.all(3),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: context.exprimaryContainer,
                    border: Border.all(color: context.extertiary),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.list_alt,
                              color: Colors.blue,
                              size: 25,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Transaction List",
                              style: context.exlabelSmall,
                            ),
                          ],
                        ),
                      ),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        reverse: true,
                        itemCount: compiareDateTrans.length,
                        itemBuilder: (context, index) => Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () async {
                              bool? delete = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsCategory(
                                    dataCategory: compiareDateTrans[index],
                                    nameWallet: widget.namewallet,
                                    idAccoutWallet: widget.idWallet,
                                  ),
                                ),
                              );
                              if (delete == true) {
                                await removetransaction(
                                  compiareDateTrans[index]["transaction_id"],
                                );
                              }
                              bool stop = false;
                              List? data = await getData();
                              if (data != [] || data.isNotEmpty) {
                                for (var dat in data) {
                                  List account = dat["Account"];
                                  for (var acco in account) {
                                    if (acco["id"] == widget.idWallet) {
                                      List budget = acco["Budget"];
                                      for (var bud in budget) {
                                        if (bud["id_Budget"] ==
                                            widget
                                                .budgetDataResive["id_Budget"]) {
                                          loading(bud, acco["transactions"]);
                                          setState(() {});
                                          stop = true;
                                          break;
                                        }
                                      }
                                    }
                                    if (stop) break;
                                  }
                                  if (stop) break;
                                }
                              }
                            },
                            child: ListTile(
                              contentPadding: const EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 0,
                                bottom: 0,
                              ),
                              leading: Container(
                                height: 35,
                                width: 35,
                                decoration: BoxDecoration(
                                  color: Color(
                                    compiareDateTrans[index]["category_Color"],
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child:
                                    //Icon( IconData( compiareDateTrans[index]["category_Icon"], fontFamily: 'MaterialIcons', ), color: const Color(0xffffffff), ),
                                    Icon(
                                      iconMapping[compiareDateTrans[index]["category_Icon"]] ??
                                          Icons.help_outline,
                                      color: const Color(0xffffffff),
                                    ),
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    compiareDateTrans[index]["category"],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.exlabelSmall,
                                  ),
                                  Text(
                                    dateWidget3(
                                      DateTime.parse(
                                        compiareDateTrans[index]["Date"],
                                      ),
                                    ),
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 65,
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: blurAmount(
                                        Text(
                                          "${widget.currency}  ${formatter.format(compiareDateTrans[index]["Amount_transactions"])}",
                                          style: const TextStyle(
                                            color: Colors.red,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        context,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    timeWidget(
                                      DateTime.parse(
                                        compiareDateTrans[index]["time"],
                                      ),
                                    ),
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
        ],
      ),
    );
  }
}
