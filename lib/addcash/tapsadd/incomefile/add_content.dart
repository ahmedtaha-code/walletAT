import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/more_ditails.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/provider_file/darkmode.dart';
import 'dart:io';

import 'package:wallet/theme/extension.dart';

//==============================================================================================
//==============================================================================================
//=============================================(3)==============================================
//==============================================================================================
//==============================================================================================
class AddContent extends StatefulWidget {
  final ValueNotifier<String> sharedTextCategory;
  final ValueNotifier<IconData> sharedIconCategory;
  final ValueNotifier<Color> sharedColorCategory;
  //----------------ناقص sharedColorsCategory
  final ValueNotifier<String> sharedTextAccount;
  final ValueNotifier<String> sharedTextAccountID;
  final ValueNotifier<String> sharedTextCurrencyAccount;
  //----------------ناقص sharedColorAccount
  //----------------ناقص sharedIconsAccount

  final ValueNotifier<File?> sharedCameraOrGallary;
  final ValueNotifier<int?> sharedColorAccount;
  final ValueNotifier<int?> sharedIconAccount;
  final ValueNotifier<String?> discribtionMoreDitailsdata;
  final ValueNotifier<DateTime?> dateMoreDitailsdata;
  final ValueNotifier<DateTime?> timeMoreDitailsdata;

  const AddContent({
    super.key,
    required this.sharedTextCategory,
    required this.sharedIconCategory,
    required this.sharedColorCategory,
    required this.sharedTextAccount,
    required this.sharedTextAccountID,
    required this.sharedTextCurrencyAccount,
    required this.sharedCameraOrGallary,
    required this.sharedColorAccount,
    required this.sharedIconAccount,
    required this.discribtionMoreDitailsdata,
    required this.dateMoreDitailsdata,
    required this.timeMoreDitailsdata,
  });

  @override
  State<AddContent> createState() => _AddContentState();
}

class _AddContentState extends State<AddContent> {
  // File? image;
  final imagePicker = ImagePicker();
  bool isPickingCamera = false;
  bool isPickingGallery = false;
  XFile? pickedImage;

  @override
  void initState() {
    super.initState();

    widget.sharedTextCategory.addListener(_onTextChanged);
    widget.sharedIconCategory.addListener(_onTextChanged);
    widget.sharedColorCategory.addListener(_onTextChanged);
    widget.sharedTextAccount.addListener(_onTextChanged);
    widget.sharedTextAccountID.addListener(_onTextChanged);
    widget.sharedTextCurrencyAccount.addListener(_onTextChanged);
    widget.sharedCameraOrGallary.addListener(_onTextChanged);
    widget.sharedColorAccount.addListener(_onTextChanged);
    widget.sharedIconAccount.addListener(_onTextChanged);
    widget.discribtionMoreDitailsdata.addListener(_onTextChanged);
    widget.dateMoreDitailsdata.addListener(_onTextChanged);
    widget.timeMoreDitailsdata.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.sharedTextCategory.removeListener(_onTextChanged);
    widget.sharedIconCategory.removeListener(_onTextChanged);
    widget.sharedColorCategory.removeListener(_onTextChanged);
    widget.sharedTextAccount.removeListener(_onTextChanged);
    widget.sharedTextAccountID.removeListener(_onTextChanged);
    widget.sharedTextCurrencyAccount.removeListener(_onTextChanged);
    widget.sharedCameraOrGallary.removeListener(_onTextChanged);
    widget.sharedColorAccount.removeListener(_onTextChanged);
    widget.sharedIconAccount.removeListener(_onTextChanged);
    widget.discribtionMoreDitailsdata.removeListener(_onTextChanged);
    widget.dateMoreDitailsdata.removeListener(_onTextChanged);
    widget.timeMoreDitailsdata.removeListener(_onTextChanged);

    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  String? discribtionMoreDitails;
  DateTime? dateMoreDitails;
  DateTime? timeMoreDitails;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Row(
          children: [
            //-------------------------------------------------------------------------------(Account)
            titleAddTop(
              () async {
                var result = await Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => AccountList()));

                if (result != null && result is Map) {
                  widget.sharedTextAccount.value =
                      result["Name_Account"] ?? widget.sharedTextAccount.value;

                  widget.sharedTextCurrencyAccount.value =
                      result["Currency"] ?? ""; //=======>
                  widget.sharedColorAccount.value = result["Color_Sub"] ?? 0;
                  widget.sharedIconAccount.value = result["Icon_Sub"] ?? 0;
                  widget.sharedTextAccountID.value = result["id"] ?? "";
                  setState(() {});
                }
              },
              "Account",
              widget.sharedTextAccount.value,
              widget.sharedIconAccount.value!,
              context,
              widget.sharedColorAccount.value!,
            ),
            //-------------------------------------------------------------------------------(Category)
            titleAddTop2(
              () async {
                final (IconData iconsX, String titleX, Color colorX) =
                    await Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => CategoryList()),
                    ) ??
                    (
                      widget.sharedIconCategory.value,
                      (widget.sharedTextCategory.value),
                      (widget.sharedColorCategory.value),
                    );
                widget.sharedTextCategory.value = titleX;
                widget.sharedIconCategory.value = iconsX;
                widget.sharedColorCategory.value = colorX;
                setState(() {});
              },
              "Category",
              widget.sharedTextCategory.value,
              widget.sharedIconCategory.value,
              widget.sharedColorCategory.value,
              context,
            ),
          ],
        ),

        Container(
          height: 80,
          margin: EdgeInsets.only(left: 5, right: 5, bottom: 5),
          decoration: BoxDecoration(
            color: context.exsecondary,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: context.exonSecondary, width: 1),
          ),
          child: Row(
            children: [
              //-----camera
              titleAddBottom(
                () async {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setStateDialog) {
                          return AlertDialog(
                            content: SizedBox(
                              height: 450,
                              child: Column(
                                children: [
                                  Container(
                                    height: 400,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF9E9E9E),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        topRight: Radius.circular(10),
                                      ),
                                      border: BoxBorder.all(width: 2),
                                    ),
                                    child:
                                        widget.sharedCameraOrGallary.value ==
                                            null
                                        ? const Icon(Icons.camera, size: 50)
                                        : Image.file(
                                            widget.sharedCameraOrGallary.value!,
                                            fit: BoxFit.cover,
                                          ),
                                    // Icon(Icons.camera, size: 40),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      MaterialButton(
                                        color: isPickingCamera
                                            ? const Color(0xff607D8B)
                                            : const Color(0xffF44336),
                                        textColor: isPickingCamera
                                            ? const Color(0xff000000)
                                            : const Color(0xffFFFFFF),
                                        onPressed: isPickingCamera
                                            ? null
                                            : () async {
                                                setStateDialog(() {
                                                  isPickingCamera = true;
                                                });
                                                try {
                                                  pickedImage =
                                                      await imagePicker
                                                          .pickImage(
                                                            maxWidth: 800,
                                                            maxHeight: 800,
                                                            imageQuality: 70,
                                                            source: ImageSource
                                                                .camera,
                                                          );
                                                  if (pickedImage != null) {
                                                    widget
                                                        .sharedCameraOrGallary
                                                        .value = File(
                                                      pickedImage!.path,
                                                    );
                                                    setStateDialog(() {});
                                                    setState(() {});
                                                  }
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    messengerBar(
                                                      context,
                                                      "Error : $e",
                                                      Icons.error,
                                                      3,
                                                    );
                                                  }
                                                } finally {
                                                  setStateDialog(() {
                                                    isPickingCamera = false;
                                                  });
                                                }
                                              },
                                        child: isPickingCamera
                                            ? const Text("Waiting...")
                                            : const Text("Camera"),
                                      ),
                                      //=======================================================================================(Gallery)
                                      //=======================================================================================(Gallery)
                                      //=======================================================================================(Gallery)
                                      MaterialButton(
                                        color: isPickingGallery
                                            ? const Color(0xff607D8B)
                                            : const Color(0xffF44336),
                                        textColor: isPickingGallery
                                            ? const Color(0xff000000)
                                            : const Color(0xffFFFFFF),
                                        onPressed: isPickingGallery
                                            ? null
                                            : () async {
                                                setStateDialog(() {
                                                  isPickingGallery = true;
                                                });
                                                try {
                                                  pickedImage =
                                                      await imagePicker
                                                          .pickImage(
                                                            maxWidth: 800,
                                                            maxHeight: 800,
                                                            imageQuality: 70,
                                                            source: ImageSource
                                                                .gallery,
                                                          );
                                                  if (pickedImage != null) {
                                                    widget
                                                        .sharedCameraOrGallary
                                                        .value = File(
                                                      pickedImage!.path,
                                                    );
                                                    setStateDialog(() {});
                                                    setState(() {});
                                                  }
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    messengerBar(
                                                      context,
                                                      "Error : $e",
                                                      Icons.error,
                                                      3,
                                                    );
                                                  }
                                                } finally {
                                                  setStateDialog(() {
                                                    isPickingGallery = false;
                                                  });
                                                }
                                              },
                                        child: isPickingGallery
                                            ? const Text("Waiting...")
                                            : const Text("Gallery"),
                                      ),
                                      //----
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              ElevatedButton(
                                onPressed: () {
                                  //    image = null;
                                  widget.sharedCameraOrGallary.value = null;
                                  setState(() {});
                                  Navigator.pop(context);
                                },
                                child: Text("Cancel And Delete"),
                              ),
                              ElevatedButton(
                                onPressed:
                                    widget.sharedCameraOrGallary.value == null
                                    ? null
                                    : () {
                                        Navigator.pop(context);
                                      },
                                child: const Text("Save"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
                3,
                "Camera",
                Icons.camera_alt,
                context,
                const Color(0xFF664EAF),
              ),

              //-------------------------------------------------------------------------------(Map)
              Consumer<ProviderFile>(
                builder: (context, value, child) {
                  if (value.gps == false || value.gps == null) {
                    return SizedBox.shrink();
                  } else {
                    return titleAddBottom(
                      () async {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text(
                                value.titleAlert,
                                style: const TextStyle(fontSize: 16),
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    value.messageAlert,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: value.methodF,
                                  child: const Text("Open"),
                                ),
                              ],
                            );
                          },
                        );
                        //=====No New Page
                      },
                      3,
                      value.txtMap,
                      value.iconMap,
                      context,
                      value.color,
                    );
                  }
                },
              ),

              //-------------------------------------------------------------------------------(More Ditails)
              titleAddBottom(
                () async {
                  final resultData = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MoreDitails(
                        discribtionMoreDitailsdata:
                            widget.discribtionMoreDitailsdata.value,
                        dateMoreDitailsdata: widget.dateMoreDitailsdata.value,
                        timeMoreDitailsdata: widget.timeMoreDitailsdata.value,
                      ),
                    ),
                  );
                  if (resultData != null) {
                    widget.discribtionMoreDitailsdata.value = resultData.$1;
                    widget.dateMoreDitailsdata.value = resultData.$2;
                    widget.timeMoreDitailsdata.value = resultData.$3;
                  }
                },
                3,
                "More Details",
                Icons.more_horiz,
                context,
                const Color(0xFF2196F3),
              ),

              //====================================================================================
            ],
          ),
        ),
      ],
    );
  }
}
//#####################################################################################################
//----------------------------------CategoryList------------------------------------
//#####################################################################################################

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});
  //+++++++++++++++++++++++++++++++++++++++++++++++

  List<String> get mainCategories => categoriesData.keys.toList();
  //---------------------------------------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          titleIncomeWidget(context, "All Categories"),

          ...List.generate(categoriesData.length, (index) {
            return Column(
              children: [
                InkWell(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SubCategoryList(
                          subCategories:
                              categoriesData[mainCategories[index]]!["subcategories"],
                          mainCategoryName: mainCategories[index],
                          mainCategoryIcon:
                              categoriesData[mainCategories[index]]!["icon"],
                          mainCategoryColor:
                              categoriesData[mainCategories[index]]!["color"],
                        ),
                      ),
                    );
                    if (result != null && context.mounted) {
                      Navigator.pop(context, result);
                    }
                  },
                  //----------------------------------------------------------------------------------------------design
                  child: listIncomeContent(
                    categoriesData[mainCategories[index]]!["color"],
                    categoriesData[mainCategories[index]]!["icon"],
                    mainCategories[index],
                    context,
                  ),
                ),
                // Divider(height: 0),
              ],
            );
          }),
        ],
      ),
    );
  }
}
//#####################################################################################################
//----------------------------------SubCategoryList------------------------------------
//#####################################################################################################

class SubCategoryList extends StatelessWidget {
  final List<Map<String, dynamic>> subCategories;
  final String mainCategoryName;
  final IconData mainCategoryIcon;
  final Color mainCategoryColor;

  const SubCategoryList({
    super.key,
    required this.subCategories,
    required this.mainCategoryName,
    required this.mainCategoryIcon,
    required this.mainCategoryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: ListView(
        padding: const EdgeInsets.only(top: 50),

        children: [
          titleIncomeWidget(context, "General"),

          InkWell(
            onTap: () => Navigator.pop(context, (
              mainCategoryIcon,
              mainCategoryName,
              mainCategoryColor,
            )),
            child: listIncomeContent(
              mainCategoryColor,
              mainCategoryIcon,
              mainCategoryName,
              context,
            ),
          ),

          titleIncomeWidget(context, "Subcategories"),

          //====================
          ...List.generate(subCategories.length, (index) {
            return InkWell(
              onTap: () {
                Navigator.pop(context, (
                  subCategories[index]["icon"],
                  subCategories[index]["name"],
                  mainCategoryColor,
                ));
              },
              child: listIncomeContent(
                mainCategoryColor,
                subCategories[index]["icon"],
                subCategories[index]["name"],
                context,
              ),
            );
          }),
        ],
      ),
    );
  }
}

//#####################################################################################################
//----------------------------------AccountList------------------------------------
//#####################################################################################################
class AccountList extends StatefulWidget {
  const AccountList({super.key});

  @override
  State<AccountList> createState() => _AccountListState();
}

class _AccountListState extends State<AccountList> {
  List? data;
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadingData();
  }

  Future<void> loadingData() async {
    data = await getData();
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose an Account"),
        actions: [
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF6C4BC4),
              foregroundColor: const Color(0xffffffff),
            ),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AddAcount()),
              );
              await loadingData();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: isLoading
          ? Center(child: const CircularProgressIndicator())
          : (data == null || data!.isEmpty)
          ? Text("No Data Available")
          : ListView.builder(
              itemCount: data!.length,
              itemBuilder: (context, index) {
                String currency = data![index]["Currency"];
                List<dynamic> accountsList = data![index]["Account"];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...accountsList.map((account) {
                      String nameAccountID = account["id"].toString();
                      String nameAccount = account["Name_Account"].toString();
                      int colorSub = account["Color_Sub"];
                      int iconSub = account["Icon_Sub"];
                      double amount = account["Amount"];
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).pop({
                            "id": nameAccountID,
                            "Name_Account": nameAccount,
                            "Currency": currency,
                            "Color_Sub": colorSub,
                            "Icon_Sub": iconSub,
                          });
                        },
                        child: SizedBox(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 35,
                                width: 35,
                                margin: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Color(colorSub),
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Icon(
                                  // IconData( iconSub, fontFamily: 'MaterialIcons', ),
                                  iconMapping[iconSub] ?? Icons.help_outline,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    nameAccount,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    amount.toString(),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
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
    );
  }
}
