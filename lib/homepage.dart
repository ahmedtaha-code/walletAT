import 'package:flutter/material.dart';
import 'package:wallet/accounts.dart';
import 'package:wallet/add_all/show_image.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/budgetsandgoals.dart';
import 'package:wallet/provider_file/darkmode.dart';
import 'package:wallet/theme/extension.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    settingData();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Map? setting;
  Future<void> settingData() async {
    setting = await getSetting();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          bool? shouldExit = await showDialog<bool>(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text(
                  "Are you sure you want to exit ?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: context.exsecondaryContainer,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                    child: const Text("Exit"),
                  ),
                ],
              );
            },
          );

          if (shouldExit == true && context.mounted) {
            Navigator.of(context).pop();
          }
        },
        child: Scaffold(
          drawer: Drawer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  //alignment: Alignment.center,
                  padding: const EdgeInsets.only(top: 30, left: 15),
                  decoration: BoxDecoration(
                    color: context.exprimaryFixed,
                    border: const Border(
                      bottom: BorderSide(width: 2, color: Colors.purple),
                    ),
                  ),

                  width: double.infinity, //secondary
                  height: 130,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                          color: const Color(0xFF616161),
                          border: BoxBorder.all(width: 2, color: Colors.purple),
                          shape: BoxShape.circle,
                        ),
                        width: 65,
                        height: 65,
                        child: const Icon(Icons.person),
                      ),

                      Expanded(
                        child: Text(
                          "Ahmed Taha",
                          style: context.extitleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                //+==============================================================
                //+==============================================================
                //+==============================================================
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Consumer<ProviderFile>(
                        builder: (context, valueProvider, child) {
                          return SwitchListTile(
                            value: valueProvider.darkLightSwitch ?? false,
                            onChanged: (value) async {
                              //print(value);
                              valueProvider.darkLightMode(value);
                              Map getData = await getSetting();
                              getData["DarkMode"] = value;
                              await setSetting(getData);

                              //setSetting(data)
                            },
                            title: Text("DarkMode", style: context.etitleSmall),
                          );
                        },
                      ),
                      //--------------------------------------------------------------------------(2)
                      Consumer<ProviderFile>(
                        builder: (context, blurValue, child) {
                          return SwitchListTile(
                            value: blurValue.blurSwitch ?? false,
                            onChanged: (value) async {
                              blurValue.blurHide(value);
                              Map getData = await getSetting();
                              getData["BlurAmount"] = value;
                              await setSetting(getData);
                            },
                            title: Text(
                              "Hide Amounts",
                              style: context.etitleSmall,
                            ),
                          );
                        },
                      ),
                      Consumer<ProviderFile>(
                        builder: (context, valueBiometric, child) {
                          return SwitchListTile(
                            value: setting!["Biometric"] ?? false,
                            onChanged: (value) async {
                              bool chack = await valueBiometric.biometricBool(
                                context,
                              );
                              if (chack == true) {
                                Map getData = await getSetting();
                                getData["Biometric"] = value;
                                setting!["Biometric"] = value;
                                await setSetting(getData);
                              }
                            },
                            title: Text(
                              "FingerPrint",
                              style: context.etitleSmall,
                            ),
                          );
                        },
                      ),
                      Consumer<ProviderFile>(
                        builder: (context, locationValue, child) {
                          return SwitchListTile(
                            value: locationValue.gps ?? false,
                            onChanged: (value) async {
                              //locationValue.gps = value;
                              locationValue.location(value);
                              Map getData = await getSetting();
                              getData["Location"] = value;
                              await setSetting(getData);
                            },
                            title: Text("Location", style: context.etitleSmall),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                ExpansionTile(
                  title: const Text("Developer Options"),
                  expandedAlignment: Alignment.topLeft,
                  children: [
                    devLO("JSON and Reset Apps", Icons.developer_mode, () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const ShowJson(),
                        ),
                        (route) => false,
                      );
                    }),
                    devLO(
                      "Image (Permanent و Temporary)",
                      Icons.image_search,
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ShowImage(),
                          ),
                          // (route) => false,
                        );
                      },
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(10),
                  height: 50,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Developed by Ahmed Taha",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          appBar: AppBar(
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(45),
              child: Container(
                margin: const EdgeInsets.only(bottom: 5, left: 10, right: 10),
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF9E9E9E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerHeight: 0,
                  indicator: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF1677FF),
                        const Color(0xFF64a5ff),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  indicatorColor: const Color(0xFFFFC107),
                  splashBorderRadius: BorderRadius.circular(20),
                  labelColor: const Color(0xFFFFFFFF),
                  labelStyle: const TextStyle(fontSize: 16),
                  unselectedLabelColor: const Color(0xFF193B75),
                  unselectedLabelStyle: const TextStyle(fontSize: 16),
                  controller: _tabController,

                  tabs: [
                    Tab(child: const Text("Account")),
                    Tab(child: const Text("Budgets & Goals")),
                    //  Tab(child: Text("Statistic")),
                  ],
                ),
              ),
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              const Accounts(),
              Budgetsandgoals(tabController: _tabController),
            ],
          ),
        ),
      ),
    );
  }
}
