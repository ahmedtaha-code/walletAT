import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/goal/addgoal.dart';
import 'package:wallet/goal/pagegoal.dart';

class OngoingGoal extends StatefulWidget {
  final TabController tabController;
  const OngoingGoal({super.key, required this.tabController});

  @override
  State<OngoingGoal> createState() => _OngoingGoalState();
}

class _OngoingGoalState extends State<OngoingGoal> {
  @override
  void initState() {
    super.initState();
    loadingSetting();
    if (widget.tabController.index == 0 &&
        !widget.tabController.indexIsChanging) {
      widget.tabController.addListener(loadingSetting);
    }
  }

  @override
  void dispose() {
    widget.tabController.removeListener(loadingSetting);
    super.dispose();
  }

  List ongoingGoals = [];
  Map? dataSetting;
  List? goal;
  final formatter = NumberFormat('#,##0.##');
  bool loading = true;
  Future<void> loadingSetting() async {
    dataSetting = await getSetting();
    if (dataSetting != null) {
      goal = dataSetting!["goal"];
      ongoingGoals =
          goal
              ?.where((item) => item["status"] == "ONGOING")
              .toList()
              .reversed
              .toList() ??
          [];
    }
    loading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        splashColor: const Color(0xffF44336),
        backgroundColor: const Color(0xFFD4AF37),
        foregroundColor: const Color(0xffffffff),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Addgoal()),
          );
          await loadingSetting();
        },
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : dataSetting == null ||
                ((dataSetting!["goal"] as List).isEmpty || ongoingGoals.isEmpty)
          //==================================================================================================no Data
          ? noData2(
              context,
              Icons.assignment_outlined,
              'No ongoing goals',
              'Tap the "+" button below to create your first goal and start your journey!',
            )
          : ListView.builder(
              itemCount: ongoingGoals.length,
              padding: EdgeInsets.only(top: 15, bottom: 70),
              itemBuilder: (context, index) {
                double line =
                    ongoingGoals[index]["totalGoal"] /
                    ongoingGoals[index]["amountGoal"];
                return Container(
                  margin: const EdgeInsets.only(left: 10, right: 10, bottom: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xffffffff),
                    border: BoxBorder.all(
                      width: 1,
                      color: Color(
                        ongoingGoals[index]["colorGoal"],
                      ).withValues(alpha: 0.3),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Material(
                    color: const Color(0x00000000),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(
                          ongoingGoals[index]["colorGoal"],
                        ).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: InkWell(
                        //splashColor: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                        onTap: () async {
                          bool? delete = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PageGoal(goalData: ongoingGoals[index]),
                            ),
                          );
                          if (delete == true && delete != null) {
                            await removeGoal(ongoingGoals[index]["idGoal"]);
                          }
                          await loadingSetting();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                            bottom: 10,
                            left: 18,
                            right: 5,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        ColorFiltered(
                                          colorFilter: ColorFilter.mode(
                                            Color(
                                              ongoingGoals[index]["colorGoal"],
                                            ),

                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            "images/target.png",
                                            height: 20,
                                            width: 20,
                                          ),
                                        ),
                                        const SizedBox(width: 7),
                                        Expanded(
                                          child: Text(
                                            ongoingGoals[index]["nameGoal"],
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        ColorFiltered(
                                          colorFilter: const ColorFilter.mode(
                                            Color(0xFF757575),
                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            "images/calendar.png",
                                            height: 14,
                                            width: 14,
                                          ),
                                        ),
                                        const SizedBox(width: 11),
                                        Text(
                                          dateWidget2(
                                            DateTime.parse(
                                              ongoingGoals[index]["targetDate"],
                                            ),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF757575),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    FittedBox(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          ColorFiltered(
                                            colorFilter: const ColorFilter.mode(
                                              Color(0xFF616161),
                                              BlendMode.srcIn,
                                            ),

                                            child: Image.asset(
                                              "images/wallet-filled-money-tool.png",
                                              height: 16,
                                              width: 16,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            " ${formatter.format(ongoingGoals[index]["totalGoal"])} out of ${formatter.format(ongoingGoals[index]["amountGoal"])} ",

                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF616161),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CircularPercentIndicator(
                                radius: 35.0,
                                lineWidth: 8.0,
                                percent: line > 1
                                    ? 1
                                    : line < 0
                                    ? 0
                                    : line,
                                progressColor: Color(
                                  ongoingGoals[index]["colorGoal"],
                                ),
                                backgroundColor: const Color(0xffc9c9c9),
                                center: Text(
                                  "${line > 1
                                      ? 100
                                      : line < 0
                                      ? 0
                                      : (formatter.format(line * 100)).toString()}%",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color(
                                      ongoingGoals[index]["colorGoal"],
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),
                              const Icon(
                                Icons.chevron_right,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
