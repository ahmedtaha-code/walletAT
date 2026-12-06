import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/addincomeexpensetransfer.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/google_map/googlegps.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/provider_file/darkmode.dart';
//==============================================================================================
//==============================================================================================
//=============================================(1)==============================================
//==============================================================================================
//==============================================================================================

//package:-
//numeric_keyboard 1.1.0
//==============
class Walletadd extends StatefulWidget {
  final Map? editTrans;
  final String? idAccountEdit;

  const Walletadd({super.key, this.editTrans, this.idAccountEdit});

  @override
  State<Walletadd> createState() => _WalletaddState();
}

class _WalletaddState extends State<Walletadd>
    with SingleTickerProviderStateMixin {
  List? data;
  Map? setting;
  Future<void> loadingData() async {
    data = await getData();
    setting = await getSetting();
    if (data != null && data!.isNotEmpty) {
      sharedTextAccount.value = data![0]["Account"][0]["Name_Account"];
      sharedTextAccountID.value = data![0]["Account"][0]["id"];
      sharedTextCurrencyAccount.value = data![0]["Currency"];
      sharedColorAccount!.value = data![0]["Account"][0]["Color_Sub"];
      sharedIconAccount!.value = data![0]["Account"][0]["Icon_Sub"];
      if (setting!.isNotEmpty) {
        if (setting!["saveId"] != null) {
          for (var dat in data!) {
            for (var account in dat["Account"]) {
              if (setting!["saveId"] == account["id"]) {
                sharedTextAccount.value = account["Name_Account"];
                sharedTextAccountID.value = account["id"];
                sharedTextCurrencyAccount.value = dat["Currency"];
                sharedColorAccount!.value = account["Color_Sub"];
                sharedIconAccount!.value = account["Icon_Sub"];
              }
            }
          }
        }
      }
    }

    setState(() {});
  }

  late TabController _tabController;
  ValueNotifier<String>? sharedTextKeyboardNumber;
  ValueNotifier<String>? sharedTextCategory;
  ValueNotifier<Color>? sharedColorCategory;
  ValueNotifier<IconData>? sharedIconCategory;
  //--------------------===========
  ////-------(Account)
  final ValueNotifier<String> sharedTextAccount = ValueNotifier<String>(
    "Loading...",
  );
  final ValueNotifier<String> sharedTextAccountID = ValueNotifier<String>("ID");
  final ValueNotifier<String> sharedTextCurrencyAccount = ValueNotifier<String>(
    "??",
  );
  ValueNotifier<int>? sharedIconAccount = ValueNotifier<int>(0);
  ValueNotifier<int>? sharedColorAccount = ValueNotifier<int>(0);
  ValueNotifier<File?>? sharedCameraOrGallary;
  //----------(More Details)
  ValueNotifier<String>? discribtionMoreDitailsdata;
  ValueNotifier<DateTime>? dateMoreDitailsdata;
  ValueNotifier<DateTime>? timeMoreDitailsdata;
  String? oldImgEdit;

  @override
  void initState() {
    super.initState();
    loadingData();
    int indx;
    if (widget.editTrans != null) {
      //===================================================================(Edit)
      //----keyboard
      double amountTransEdit = widget.editTrans!["Amount_transactions"];
      String changetoString;
      if (widget.editTrans!["Amount_transactions"] < 0) {
        amountTransEdit = -widget.editTrans!["Amount_transactions"];
      }
      if (amountTransEdit % 1 == 0) {
        changetoString = amountTransEdit.toInt().toString();
      } else {
        changetoString = amountTransEdit.toString();
      }
      sharedTextKeyboardNumber = ValueNotifier<String>(changetoString);
      //-------(Category)
      sharedTextCategory = ValueNotifier<String>(widget.editTrans!["category"]);
      sharedColorCategory = ValueNotifier<Color>(
        Color(widget.editTrans!["category_Color"]),
      );
      sharedIconCategory = ValueNotifier<IconData>(
        // IconData( widget.editTrans!["category_Icon"], fontFamily: 'MaterialIcons', ),
        iconMapping[widget.editTrans!["category_Icon"]] ?? Icons.help_outline,
      );
      //-------(Account)

      //--------(img)

      sharedCameraOrGallary = ValueNotifier<File?>(
        widget.editTrans!["Camera_Gallery"] == ""
            ? null
            : File(widget.editTrans!["Camera_Gallery"]),
      );
      //----
      discribtionMoreDitailsdata = ValueNotifier<String>(
        widget.editTrans!["Description_transactions"],
      );

      dateMoreDitailsdata = ValueNotifier<DateTime>(
        DateTime.parse(widget.editTrans!["Date"]),
      );
      //timeMoreDitailsdata = ValueNotifier<DateTime>(DateTime.now());

      timeMoreDitailsdata = ValueNotifier<DateTime>(
        DateTime.parse(widget.editTrans!["time"]),
      );
      //-----Old img
      oldImgEdit = widget.editTrans!["Camera_Gallery"];
    } else {
      sharedTextKeyboardNumber = ValueNotifier<String>('');
      //-------(Category)
      sharedTextCategory = ValueNotifier<String>(categoriesData.keys.first);
      sharedColorCategory = ValueNotifier<Color>(
        categoriesData[categoriesData.keys.first]?["color"],
      );
      sharedIconCategory = ValueNotifier<IconData>(
        categoriesData[categoriesData.keys.first]?["icon"],
      );
      //-------(Account)
      sharedCameraOrGallary = ValueNotifier<File?>(null);
      discribtionMoreDitailsdata = ValueNotifier<String>("");
      dateMoreDitailsdata = ValueNotifier<DateTime>(DateTime.now());
      timeMoreDitailsdata = ValueNotifier<DateTime>(DateTime.now());
    }

    if (widget.editTrans == null || widget.editTrans!["type"] == "Expense") {
      indx = 1;
    } else if (widget.editTrans!["type"] == "Transfer") {
      indx = 2;
    } else {
      indx = 0;
    }

    _tabController = TabController(length: 3, initialIndex: indx, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
    locationWalletAdd();
  }

  //==================map
  StreamSubscription<ServiceStatus>? _serviceStatusStreamSubscription;

  void locationWalletAdd() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (!mounted) return;
      final locationProvider = Provider.of<ProviderFile>(
        context,
        listen: false,
      );
      if (context.read<ProviderFile>().gps == true) {
        await checkPermissionAndService(locationProvider);
        if (!mounted) return;
        //------------stream
        _serviceStatusStreamSubscription = Geolocator.getServiceStatusStream()
            .listen((ServiceStatus status) async {
              if (!mounted) return;
              await checkPermissionAndService(locationProvider);
            });
      }
    });
  }

  Future<void> checkPermissionAndService(ProviderFile provider) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      provider.updateState(
        const Color(0xffF44336),
        "GPS (off)",
        "Location Services Disabled",
        "Please enable location services (GPS) to use this feature.",
        Icons.location_off,
        () async {
          await Geolocator.openLocationSettings();
          locationWalletAdd();
          if (mounted) {
            Navigator.pop(context);
          }
        },
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        provider.updateState(
          const Color(0xffFFFF00),
          "GPS (denied)",
          "Location Permission Required",
          "This app needs access to your location to provide better features and services. Please allow location access.",
          Icons.location_disabled,
          () async {
            permission = await Geolocator.requestPermission();

            locationWalletAdd();
            if (mounted) {
              Navigator.pop(context);
            }
          },
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // provider.updateState(Colors.red, "xx Permissions are permanently denied");
      provider.updateState(
        const Color(0xffFF9800),
        "Permissions (X)",
        "Location Permission Denied",
        "Location permissions are permanently denied. Please enable them manually from app settings to use this feature.",
        Icons.location_disabled,
        () async {
          await Geolocator.openAppSettings();
          locationWalletAdd();
          if (mounted) {
            Navigator.pop(context);
          }
        },
      );
      return;
    }
    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      try {
        Position position = await Geolocator.getCurrentPosition();
        //--------------------------------location Name
        List placemarks = await Geocoding().placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        //-----------------------------------
        if (widget.editTrans != null &&
            widget.editTrans!["location"]["place_name"] != null) {
          latitudeJSON = widget.editTrans!["location"]["latitude"];
          longitudeJSON = widget.editTrans!["location"]["longitude"];
          placeJSON = widget.editTrans!["location"]["place_name"];

          //----
          latitudeGoogle = widget.editTrans!["location"]["latitude"];
          longitudeGoogle = widget.editTrans!["location"]["longitude"];
          placeGoogle = widget.editTrans!["location"]["place_name"];
        } else {
          latitudeJSON = position.latitude;
          longitudeJSON = position.longitude;
          placeJSON = placemarks[0].street;
          //-----
          latitudeGoogle = position.latitude;
          longitudeGoogle = position.longitude;
          placeGoogle = placemarks[0].street;
        }

        //-----------------------------------
        provider.updateState(
          const Color(0xff4CAF50),
          "GPS (On)",
          "Location Detected",
          "Your location has been detected automatically. If you want to change your location, tap below to open Google Maps.",
          Icons.location_on,
          () async {
            final getNewLocation = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GoogleGps(
                  latitudeGoogle: latitudeGoogle!,
                  longitudeGoogle: longitudeGoogle!,
                  oldLocation: placeGoogle!,
                ),
              ),
            );
            if (!context.mounted) return;
            if (mounted && getNewLocation != null) {
              placeJSON = getNewLocation.$1;
              latitudeJSON = getNewLocation.$2;
              longitudeJSON = getNewLocation.$3;
              changeLocationEdit = true;
              Navigator.pop(context);
            }
          },
        );
        return;
      } catch (e) {
        if (mounted) {
          messengerBar(context, "Error GPS : ($e)", Icons.error, 1);
        }
        locationWalletAdd();
      }
    }
  }

  List<String> tapName = ["Income", "Expense", "Transfer"];
  @override
  void dispose() {
    if (setting!["Location"] == true) {
      //try {
      if (_serviceStatusStreamSubscription != null) {
        _serviceStatusStreamSubscription!.cancel();
      }
    }

    _tabController.dispose();
    sharedTextKeyboardNumber!.dispose();
    sharedTextCategory!.dispose();
    sharedIconCategory!.dispose();
    sharedColorCategory!.dispose();
    sharedTextAccount.dispose();
    sharedTextAccountID.dispose();
    sharedIconAccount!.dispose();
    sharedColorAccount!.dispose();
    sharedCameraOrGallary!.dispose();
    discribtionMoreDitailsdata!.dispose();
    dateMoreDitailsdata!.dispose();
    timeMoreDitailsdata!.dispose();
    super.dispose();
  }

  Future<void> deleteImg(String imgToDelete) async {
    if (await File(imgToDelete).exists()) {
      final cacheDir = await getTemporaryDirectory();
      final fileName = imgToDelete.toString().split('/').last;
      final file = File('${cacheDir.path}/$fileName');
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (e) {
          if (mounted) {
            messengerBar(context, "Error : $e", Icons.error, 3);
          }
        }
      }
    }
    if (await File(imgToDelete).exists()) {
      final file = File(imgToDelete.toString());
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (e) {
          if (mounted) {
            messengerBar(context, "Error : $e", Icons.error, 3);
          }
        }
      }
    }
  }

  String sCG = "";
  String massageBar = "Record created successfully";
  IconData iconMassageBar = Icons.check_circle;
  double? latitudeJSON;
  double? longitudeJSON;
  String? placeJSON;
  double? latitudeGoogle;
  double? longitudeGoogle;
  String? placeGoogle;
  bool changeLocationEdit = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight + kTextTabBarHeight),
        child: ValueListenableBuilder(
          valueListenable: sharedColorAccount!,
          builder: (context, value, child) {
            return AppBar(
              backgroundColor: Color(value).withValues(alpha: 0.8),
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                  //------------------------------------------------------Save
                  InkWell(
                    onTap: () async {
                      bool deletedMoveto = false;
                      sharedCameraOrGallary!.value.toString();
                      //====================================================================(save Image)
                      if (sharedCameraOrGallary!.value != null) {
                        final directory =
                            await getApplicationDocumentsDirectory();
                        final String uniqueFileName =
                            'img_${DateTime.now().millisecondsSinceEpoch}.jpg';

                        final String originalPath =
                            sharedCameraOrGallary!.value!.path;
                        final File permanentImage = await File(
                          originalPath,
                        ).copy('${directory.path}/$uniqueFileName');
                        try {
                          final originalFile = File(originalPath);
                          if (await originalFile.exists()) {
                            await originalFile.delete();
                          }
                        } catch (e) {
                          if (context.mounted) {
                            messengerBar(context, "Error : $e", Icons.error, 3);
                          }
                        }
                        sCG = permanentImage.path.toString();
                      }
                      //-- -1, 1
                      int currentSign = _tabController.index > 0 ? -1 : 1;
                      double rawValue =
                          double.tryParse(sharedTextKeyboardNumber!.value) ??
                          0.0;
                      double finalValueWithSign = rawValue * currentSign;
                      int colorIntC = sharedColorCategory!.value.toARGB32();
                      int iconIntC = sharedIconCategory!.value.codePoint;
                      bool update = false;

                      if (widget.editTrans != null) {
                        //================(img)
                        if (widget.editTrans!["Camera_Gallery"] != "" &&
                            oldImgEdit != sCG) {
                          await deleteImg(widget.editTrans!["Camera_Gallery"]);
                        }
                        //=============(Map)
                        if (widget.editTrans!["location"]["place_name"] !=
                                null &&
                            changeLocationEdit == false) {
                          latitudeJSON =
                              widget.editTrans!["location"]["latitude"];
                          longitudeJSON =
                              widget.editTrans!["location"]["longitude"];
                          placeJSON =
                              widget.editTrans!["location"]["place_name"];
                        }
                      }
                      if (data != null) {
                        for (var xx in data!) {
                          List yy = xx["Account"];
                          for (var account in yy) {
                            if (account["id"] == sharedTextAccountID.value) {
                              if (widget.editTrans != null) {
                                if (widget.idAccountEdit ==
                                    sharedTextAccountID.value) {
                                  account["Amount"] =
                                      account["Amount"] +
                                      ((finalValueWithSign) -
                                          (widget
                                              .editTrans!["Amount_transactions"]));
                                } else {
                                  account["Amount"] =
                                      account["Amount"] + finalValueWithSign;
                                }
                              } else {
                                account["Amount"] =
                                    account["Amount"] + finalValueWithSign;
                              }

                              if (widget.editTrans != null &&
                                  widget.idAccountEdit ==
                                      sharedTextAccountID.value) {
                                for (var trans in account["transactions"]) {
                                  if (trans["transaction_id"] ==
                                      widget.editTrans!["transaction_id"]) {
                                    trans["Date"] = dateMoreDitailsdata!.value
                                        .toIso8601String();
                                    trans["time"] = timeMoreDitailsdata!.value
                                        .toIso8601String();
                                    trans["type"] =
                                        tapName[_tabController.index];
                                    trans["category"] =
                                        sharedTextCategory!.value;
                                    trans["category_Color"] = colorIntC;
                                    trans["category_Icon"] = iconIntC;
                                    trans["Description_transactions"] =
                                        discribtionMoreDitailsdata!.value;
                                    trans["Amount_transactions"] =
                                        finalValueWithSign;
                                    trans["Camera_Gallery"] = sCG;
                                    trans["location"] = {
                                      "latitude": latitudeJSON,
                                      "longitude": longitudeJSON,
                                      "place_name": placeJSON,
                                    };
                                    massageBar = "Edit Done";
                                    iconMassageBar = Icons.edit;
                                    update = true;
                                    break;
                                  }
                                }
                              } else {
                                account["transactions"].add({
                                  "transaction_id":
                                      "transaction_${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(10000)}",
                                  "Date": dateMoreDitailsdata!.value
                                      .toIso8601String(),
                                  "time": timeMoreDitailsdata!.value
                                      .toIso8601String(),
                                  "type": tapName[_tabController.index],
                                  "category": sharedTextCategory!.value,
                                  "category_Color": colorIntC,
                                  "category_Icon": iconIntC,
                                  "Description_transactions":
                                      discribtionMoreDitailsdata!.value,
                                  "Amount_transactions": finalValueWithSign,
                                  "Camera_Gallery": sCG,
                                  "location": {
                                    "latitude": latitudeJSON,
                                    "longitude": longitudeJSON,
                                    "place_name": placeJSON,
                                  },
                                });
                                account["transactions"].sort((a, b) {
                                  DateTime start = DateTime.parse(a["Date"]);
                                  DateTime end = DateTime.parse(b["Date"]);
                                  return start.compareTo(end);
                                });
                              }
                              update = true;
                              break;
                            }
                          }
                          if (update) break;
                        }
                        if (widget.editTrans != null &&
                            widget.idAccountEdit != sharedTextAccountID.value) {
                          for (var xx in data!) {
                            List yy = xx["Account"];
                            for (var account in yy) {
                              if (account["id"] == widget.idAccountEdit) {
                                account["Amount"] =
                                    account["Amount"] -
                                    widget.editTrans!["Amount_transactions"];

                                account["transactions"].removeWhere(
                                  (del) =>
                                      del["transaction_id"] ==
                                      widget.editTrans!["transaction_id"],
                                );
                              }
                            }
                          }
                          massageBar = "Edit Done";
                          iconMassageBar = Icons.edit;
                          deletedMoveto = true;
                        }
                        if (update) {
                          await setData(data!);
                        }
                        if (context.mounted) {
                          messengerBar(context, massageBar, iconMassageBar, 1);
                          // Navigator.of(context).pop();
                          Navigator.pop(context, (true, deletedMoveto));
                        }
                      }
                    },
                    child: const Icon(
                      Icons.save,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                ],
              ),
              bottom: TabBar(
                dividerColor: const Color(0xff9E9E9E),
                controller: _tabController,
                labelColor: const Color(0xffffffff),
                indicatorColor: Color(value).withValues(alpha: 1, green: 1),
                indicatorWeight: 5,
                unselectedLabelColor: const Color(0xf0000000),
                scrollController: TabBarScrollController(),

                tabs: [
                  const Tab(
                    child: Text(
                      "Income",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Tab(
                    child: Text(
                      "Expense",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Tab(
                    child: Text(
                      "Transfer",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: TabBarView(
        physics: NeverScrollableScrollPhysics(),
        controller: _tabController,
        children: [
          AddIncomeExpenseTransfer(
            signMultiplier: 1, //======================================== 1
            sharedTextKeyboardNumber: sharedTextKeyboardNumber!,
            sharedTextCategory: sharedTextCategory!,
            sharedIconCategory: sharedIconCategory!,
            sharedColorCategory: sharedColorCategory!,
            sharedTextAccount: sharedTextAccount,
            sharedTextAccountID: sharedTextAccountID,
            sharedTextCurrencyAccount: sharedTextCurrencyAccount,
            sharedCameraOrGallary: sharedCameraOrGallary!,
            sharedColorAccount: sharedColorAccount!,
            sharedIconAccount: sharedIconAccount!,
            discribtionMoreDitailsdata: discribtionMoreDitailsdata!,
            dateMoreDitailsdata: dateMoreDitailsdata!,
            timeMoreDitailsdata: timeMoreDitailsdata!,
          ),
          AddIncomeExpenseTransfer(
            signMultiplier: -1,
            sharedTextKeyboardNumber: sharedTextKeyboardNumber!,
            sharedTextCategory: sharedTextCategory!,
            sharedIconCategory: sharedIconCategory!,
            sharedColorCategory: sharedColorCategory!,
            sharedTextAccount: sharedTextAccount,
            sharedTextAccountID: sharedTextAccountID,
            sharedTextCurrencyAccount: sharedTextCurrencyAccount,
            sharedCameraOrGallary: sharedCameraOrGallary!,
            sharedColorAccount: sharedColorAccount!,
            sharedIconAccount: sharedIconAccount!,
            discribtionMoreDitailsdata: discribtionMoreDitailsdata!,
            dateMoreDitailsdata: dateMoreDitailsdata!,
            timeMoreDitailsdata: timeMoreDitailsdata!,
          ),
          AddIncomeExpenseTransfer(
            signMultiplier: -1,
            sharedTextKeyboardNumber: sharedTextKeyboardNumber!,
            sharedTextCategory: sharedTextCategory!,
            sharedIconCategory: sharedIconCategory!,
            sharedColorCategory: sharedColorCategory!,
            sharedTextAccount: sharedTextAccount,
            sharedTextAccountID: sharedTextAccountID,
            sharedTextCurrencyAccount: sharedTextCurrencyAccount,
            sharedCameraOrGallary: sharedCameraOrGallary!,
            sharedColorAccount: sharedColorAccount!,
            sharedIconAccount: sharedIconAccount!,
            discribtionMoreDitailsdata: discribtionMoreDitailsdata!,
            dateMoreDitailsdata: dateMoreDitailsdata!,
            timeMoreDitailsdata: timeMoreDitailsdata!,
          ),
        ],
      ),
    );
  }
}
