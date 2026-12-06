import 'package:flutter/material.dart';
import 'package:wallet/goal/status/achieve_goal.dart';
import 'package:wallet/goal/status/ongoing_goal.dart';

class StatusGoal extends StatefulWidget {
  final int indexNUm;
  const StatusGoal({super.key, required this.indexNUm});

  @override
  State<StatusGoal> createState() => _StatusGoalState();
}

class _StatusGoalState extends State<StatusGoal>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: 2,
      initialIndex: widget.indexNUm,
      vsync: this,
    );
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          backgroundColor: const Color(0x00000000),
          elevation: 0,
          flexibleSpace: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset(
                  'images/goal_mountain.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const Positioned(
                bottom: 50,
                left: 20,
                child: Text(
                  "Plan Today, achieve tomorrow",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          title: const Text(
            "Goal",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(35),
            child: Container(
              height: 35,
              color: const Color(0xff9E9E9E).withValues(alpha: 0.7),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: const BoxDecoration(color: Color(0xFF6C4BC4)),
                labelColor: const Color(0xffffffff),
                dividerHeight: 0,
                labelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),

                unselectedLabelColor: Colors.white,
                controller: tabController,
                tabs: [
                  const Tab(child: Text("ONGOING")),
                  const Tab(child: Text("ACHIEVE")),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          OngoingGoal(tabController: tabController),
          AchieveGoal(tabController: tabController),
        ],
      ),
    );
  }
}
