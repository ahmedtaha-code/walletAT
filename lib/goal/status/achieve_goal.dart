import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/goal/pagegoal.dart';

class AchieveGoal extends StatefulWidget {
  final TabController tabController;
  const AchieveGoal({super.key, required this.tabController});

  @override
  State<AchieveGoal> createState() => _AchieveGoalState();
}

class _AchieveGoalState extends State<AchieveGoal> {
  @override
  void initState() {
    super.initState();
    loadingSetting();
    if (widget.tabController.index == 1) {
      widget.tabController.addListener(loadingSetting);
    }
  }

  @override
  void dispose() {
    widget.tabController.removeListener(loadingSetting);
    super.dispose();
  }

  List achieveGoals = [];
  Map? dataSetting;
  List? goal;
  final formatter = NumberFormat('#,##0.##');
  bool loading = true;

  Future<void> loadingSetting() async {
    dataSetting = await getSetting();
    if (dataSetting != null) {
      goal = dataSetting!["goal"];
      achieveGoals =
          goal
              ?.where((item) => item["status"] == "ACHIEVE")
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
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : (dataSetting == null ||
                (dataSetting!["goal"] as List).isEmpty ||
                achieveGoals.isEmpty)
          //==================================================================================================no Data
          ? noData2(
              context,
              Icons.emoji_events_outlined,
              'No achieved goals yet',
              'Complete tasks from your ongoing goals to see your achievements here.',
            )
          : ListView.builder(
              itemCount: achieveGoals.length,
              padding: const EdgeInsets.only(top: 15),
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        bottom: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffffffff),
                        border: BoxBorder.all(
                          width: 1,
                          color: Color(
                            achieveGoals[index]["colorGoal"],
                          ).withValues(alpha: 0.3),
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Material(
                        color: const Color(0x00000000),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(
                              achieveGoals[index]["colorGoal"],
                            ).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(19),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () async {
                              bool? delete = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      PageGoal(goalData: achieveGoals[index]),
                                ),
                              );
                              if (delete == true && delete != null) {
                                await removeGoal(achieveGoals[index]["idGoal"]);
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            ColorFiltered(
                                              colorFilter: ColorFilter.mode(
                                                Color(
                                                  achieveGoals[index]["colorGoal"],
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
                                                achieveGoals[index]["nameGoal"],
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
                                              colorFilter:
                                                  const ColorFilter.mode(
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
                                              "Achieved at ${Jiffy.parse(achieveGoals[index]["doneAchieve"]).yMMMd}",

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
                                                CrossAxisAlignment.start,

                                            children: [
                                              ColorFiltered(
                                                colorFilter:
                                                    const ColorFilter.mode(
                                                      Color(0xFF757575),
                                                      BlendMode.srcIn,
                                                    ),
                                                child: Image.asset(
                                                  "images/money.png",
                                                  height: 14,
                                                  width: 14,
                                                ),
                                              ),
                                              const SizedBox(width: 11),
                                              Text(
                                                formatter.format(
                                                  achieveGoals[index]["amountGoal"],
                                                ), //------------------------logo cash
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
                                    percent: 1,
                                    progressColor: const Color(0xFFD4AF37),
                                    backgroundColor: const Color(0xffc9c9c9),
                                    center: const Text(
                                      "100%",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Color(0xFFD4AF37),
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
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Image.asset(
                        "images/achieve.png",
                        height: 40,
                        width: 40,
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
