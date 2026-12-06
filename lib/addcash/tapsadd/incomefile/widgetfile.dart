import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/provider_file/darkmode.dart';
import 'package:wallet/theme/extension.dart';

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//--------------------------(All Categories)----------------------------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget titleIncomeWidget(BuildContext context, String txt) {
  return Container(
    padding: const EdgeInsets.only(left: 13, top: 10, bottom: 10),

    decoration: BoxDecoration(
      border: Border.symmetric(
        horizontal: BorderSide(width: 1, color: context.extertiary),
      ),
    ),
    child: Text(
      txt,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: context.exsurfaceTint,
      ),
    ),
  );
}

Widget listIncomeContent(
  Color mainCategoryColor,
  IconData subCategories,
  String nameSubCategories,
  BuildContext context,
) {
  return Row(
    children: [
      Container(
        height: 40,
        width: 40,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: mainCategoryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(subCategories),
      ),
      Text(
        nameSubCategories,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ],
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(All account , camera, map, More Ditails )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//Account
Widget titleAddTop(
  VoidCallback onTap,
  String textTitle,
  String textSubtitle,
  int icons,
  BuildContext context,
  int color,
) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: context.exsecondary,
          borderRadius: BorderRadius.circular(10),
          border: BoxBorder.all(width: 1, color: context.exonSecondary),
        ),
        height: 60,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: Color(color),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  // IconData(icons, fontFamily: 'MaterialIcons'),
                  iconMapping[icons] ?? Icons.help_outline,
                  color: const Color(0xFFFFFFFF),
                ),
              ),
            ),
            SizedBox(
              width: 88,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(textTitle, style: context.exlabelLarge),
                  const SizedBox(height: 3),
                  Text(
                    textSubtitle,
                    style: context.ebodyLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            //Spacer(),
            Padding(
              padding: const EdgeInsets.all(8),
              child: const Icon(Icons.chevron_right, color: Colors.grey),
            ),
          ],
        ),
      ),
    ),
  );
}

//Cattogry
Widget titleAddTop2(
  VoidCallback onTap,
  String textTitle,
  String textSubtitle,
  IconData icons,
  Color color,
  BuildContext context,
) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: context.exsecondary,
          borderRadius: BorderRadius.circular(10),
          border: BoxBorder.all(width: 1, color: context.exonSecondary),
        ),
        height: 60,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // SizedBox(width: 15),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icons, color: const Color(0xFFFFFFFF)),
              ),
            ),
            SizedBox(
              width: 88,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(textTitle, style: context.exlabelLarge),
                  const SizedBox(height: 3),
                  Text(
                    textSubtitle,
                    style: context.ebodyLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            //Spacer(),
            Padding(
              padding: const EdgeInsets.all(8),
              child: const Icon(Icons.chevron_right, color: Colors.grey),
            ),
          ],
        ),
      ),
    ),
  );
}

//-------------------------------------------------
Widget titleAddBottom(
  VoidCallback onTap,
  int flex,
  String textTitle,
  IconData icon,
  BuildContext context,
  Color color,
) {
  return Expanded(
    flex: flex,
    child: GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color),
          ),
          Text(textTitle, style: context.ebodyLarge),
        ],
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(              add Account               )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget addAccountText(BuildContext context, String text, IconData icons) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 15),
    child: Row(
      children: [
        Icon(icons, size: 22, color: const Color(0xFF6C4BC4)),
        const SizedBox(width: 5),
        Text(text, style: context.exbodyMedium),
      ],
    ),
  );
}

//-------------------------------------------------
Widget addAccountTextField(
  String hintText,
  VoidCallback ontap,
  TextEditingController textEditingController,
  BuildContext context,
) {
  return TextField(
    controller: textEditingController,
    readOnly: true,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(hintText: hintText),
    style: context.etitleSmall,
    onTap: ontap,
  );
}

//--------------------------------------------------
Widget addAccountNameTextField(
  String hintText,
  TextEditingController controller,
  BuildContext context,
  bool saveButton,
) {
  return TextField(
    onChanged: (value) {
      int x = value.trim().length;
      if (x > 0) {
        saveButton = true;
      }
    },
    keyboardType: TextInputType.text,
    controller: controller,
    style: context.exbodyMedium,
    maxLength: 30,
    decoration: InputDecoration(hintText: hintText),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(            Account OverView             )----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget blurAmount(Widget txtW, BuildContext context) {
  final num = context.watch<ProviderFile>(); //2
  return ClipRRect(
    child: Stack(
      children: [
        txtW,
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: num.blurNum, sigmaY: num.blurNum),
            child: Container(color: const Color(0x00000000)),
          ),
        ),
      ],
    ),
  );
}

//=========================================
Widget accountOverView(
  String text,
  String currency,
  Color color,
  IconData icon,
  BuildContext context,
) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color.withValues(alpha: 0.3),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 25,
            width: 25,

            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Icon(icon, size: 16),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: context.exsecondaryContainer,
              ),
            ),
          ),
          FittedBox(
            child: blurAmount(
              Text(
                currency,
                style: TextStyle(fontWeight: FontWeight.bold, color: color),
              ),
              context,
            ),
          ),
        ],
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(              noData               )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget noData2(BuildContext context, IconData icons, String txt1, String txt2) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //===========================================
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: context.exonPrimary,
              shape: BoxShape.circle,
            ),
            child: Icon(icons, size: 72, color: context.exonPrimaryFixed),
          ),
          //==============================
          // Icon(Icons.assignment_outlined, size: 72, color: Colors.grey),
          const SizedBox(height: 16),
          Text(txt1, style: context.exheadlineLarge),
          const SizedBox(height: 8),
          Text(
            txt2,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    ),
  );
}

//----------------------------------------------------------
Widget noData(BuildContext context, VoidCallback funtion) {
  return SizedBox(
    height: 400,
    width: MediaQuery.of(context).size.width,
    child: Center(
      child: SizedBox(
        height: 320,
        width: 350,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Image(
              image: AssetImage("images/pngegg0.png"),
              height: 200,
              width: 200,
            ),
            const SizedBox(height: 5),
            Text("Welcome to My Wallet!", style: context.extitleMedium),
            Text(
              "Please add an account to get started",
              style: context.exdisplayMedium,
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                //0xFF6C63FF
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.add, size: 18),
              onPressed: funtion,
              label: const Text("Add Account"),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget noTransactions(BuildContext context) {
  return SizedBox(
    height: 400,
    width: MediaQuery.of(context).size.width,
    child: Container(
      margin: const EdgeInsets.only(top: 100),
      child: Column(
        children: [
          const Image(
            image: AssetImage("images/pngegg.png"),
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 10),
          Text("No Record", style: context.exbodySmall),
          const SizedBox(height: 10),
          Text(
            "Tap the + Button to add your first record",
            style: context.exdisplaySmall,
          ),
        ],
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(              details Category               )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget detailsTitleCategory(String text) {
  return SizedBox(
    width: 100,
    height: 40,
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(              Date and Time             )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
String timeWidget(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'hh:mm a');
}

String dateWidget(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'MMM dd, yyyy');
}

String dateWidget2(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'MM/dd/yyyy');
}

String dateWidget3(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'MMM dd yyyy');
}

String dateWidget4(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'MMM dd');
}

String dateWidget5(DateTime datetime) {
  return Jiffy.parseFromDateTime(datetime).format(pattern: 'dd');
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(           Budgets Or Goals             )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget textC(String txt, Color color) {
  return Text(
    txt,
    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color),
  );
}

Widget addBudgetsOrGoalsNewFirstTime(
  String text,
  BuildContext context,
  VoidCallback onTap,
) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 28),
    child: Material(
      color: const Color(0x00000000),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        splashColor: const Color(0xFF6C4BC4).withValues(alpha: 0.3),
        highlightColor: const Color(0xFFFFC107).withValues(alpha: 0.3),
        onTap: onTap,
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            dashPattern: const [5, 2],
            color: const Color(0xff6c6c6c),
            strokeWidth: 2,
            radius: const Radius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add,
                  color: context.outlineIcons,
                  size: 23,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(width: 5),
                Text(text, style: context.exbodySmall),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

//------------------------------------------------------------------------------------------------
Widget countNum(
  String txtCount,
  Color color,
  String img,
  String txtSub,
  VoidCallback onTap,
) {
  return Expanded(
    child: InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.symmetric(vertical: 5),

        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 0.5, color: color.withValues(alpha: 0.7)),
        ),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                child: Image.asset(img, height: 25, width: 25),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  txtCount,
                  style: TextStyle(
                    color: color,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  txtSub,
                  style: const TextStyle(
                    color: Color(0xff5d5d5d),
                    fontWeight: FontWeight.bold,

                    fontSize: 12,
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

Widget budgetBar(
  Color color,
  Color color2,
  String tit,
  String curr,
  String num,
  String img,
  BuildContext context,
) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.symmetric(vertical: 5),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1, color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            height: 40,
            width: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.4),
              shape: BoxShape.circle,
            ),
            child: Image.asset(img, height: 25, width: 25),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tit,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: blurAmount(
                    Text(
                      "$curr $num",
                      style: TextStyle(
                        color: color2,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    context,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

//----------------------------------------------------  Add Goal mini
Widget addGoalmini(
  BuildContext context,
  VoidCallback onTap,
  String txtTitle,
  String txtSub,
) {
  return Container(
    margin: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),

      color: const Color(0xFF2196F3).withValues(alpha: 0.2),
    ),
    child: Material(
      color: const Color(0x00000000),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              const DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  radius: Radius.circular(5),
                  dashPattern: [5, 2],
                  color: Color(0xff6c6c6c),
                  strokeWidth: 2,
                ),
                child: Icon(
                  Icons.add,
                  color: Color(0xFF2196F3), // context.outlineIcons,
                  size: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    txtTitle,
                    style: const TextStyle(
                      color: Color(0xFF2196F3),

                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    //context.ebodyLarge
                  ),
                  Text(
                    txtSub,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(               Goals Page               )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Widget buttonDepositWithdrawAchieve(
  VoidCallback onTap,
  String text,
  String img,
  Color color,
) {
  return Expanded(
    child: Material(
      color: const Color(0x00000000),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Image(image: AssetImage(img), height: 50, width: 50),
              const SizedBox(height: 10),

              Text(
                text,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------(              Budget Page               )-----------------
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DateTime dateTimeManageStart(String txt) {
  DateTime now = DateTime.now();

  if (txt == "Weekly") {
    int daysSaturday = (now.weekday - 6) % 7;
    DateTime startWeek = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: daysSaturday));

    return startWeek;
  } else if (txt == "Monthly") {
    return DateTime(now.year, now.month);
  } else if (txt == "Quarterly") {
    int currentQuarter = ((now.month - 1) / 3).floor() + 1;
    int startMonthOfQuarter = (currentQuarter * 3) - 2;
    DateTime firstDayOfQuarter = DateTime(now.year, startMonthOfQuarter, 1);
    return firstDayOfQuarter;
  } else {
    //Yearly
    return DateTime(now.year, 1, 1);
  }
}

DateTime dateTimeManageEnd(String txt) {
  DateTime now = DateTime.now();

  if (txt == "Weekly") {
    int daysSaturday = (now.weekday - 6) % 7;
    DateTime startWeek = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: daysSaturday));

    DateTime endWeek = startWeek.add(
      const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
    );
    return endWeek;
  } else if (txt == "Monthly") {
    return DateTime(now.year, now.month + 1, 0, 23, 59, 59);
  } else if (txt == "Quarterly") {
    int currentQuarter = ((now.month - 1) / 3).floor() + 1;
    int endMonthOfQuarter = currentQuarter * 3;
    DateTime lastDayOfQuarter = DateTime(
      now.year,
      endMonthOfQuarter + 1,
      0,
      23,
      59,
      59,
      000,
    );
    return lastDayOfQuarter;
  } else {
    //Yearly
    return DateTime(now.year + 1, 1, 0, 23, 59, 59);
  }
}
//=================================================================

(List, double) calData(Map budgetDataResive, List transactionsDataResive) {
  DateTime now = DateTime.now();
  List finishedTrans = [];
  List compiareDateTrans = [];
  double totalbudget = 0;
  //^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^(تشابه الاسماء)^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^(1)

  for (var budgetPrimary in budgetDataResive.entries) {
    if (budgetPrimary.key == "Category_Budget") {
      Map categoryBudget = budgetPrimary.value;
      //==================================================Map budget sub
      for (var budgetSub in categoryBudget.entries) {
        List subcategoriesBudget = budgetSub.value["subcategories"];
        for (var trans in transactionsDataResive) {
          if (trans["category"] == budgetSub.key) {
            finishedTrans.add(trans);
          } else {
            for (var nameSubBudget in subcategoriesBudget) {
              if (trans["category"] == nameSubBudget["name"]) {
                finishedTrans.add(trans);
              }
            }
          }
        }
        //}
      }
    }
  }
  //^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^(تصفية الاسماء بالتاريخ)^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^(2)
  //------------------------------------------------------(Weekly)
  int daysSaturday = (now.weekday - 6) % 7;
  DateTime startWeek = DateTime(
    now.year,
    now.month,
    now.day,
  ).subtract(Duration(days: daysSaturday));

  DateTime endWeek = startWeek.add(
    const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
  );
  //------------------------------------------------------(Quarterly)
  int quarterNow = ((now.month - 1) / 3).floor() + 1;
  compiareDateTrans = finishedTrans.where((e) {
    if (e["Amount_transactions"] <= 0) {
      DateTime dateT = DateTime.parse(e["Date"]);
      // totalbudget = totalbudget + e["Amount_transactions"];
      if (budgetDataResive["Period_Budget"] == "Weekly") {
        return dateT.isAfter(startWeek.subtract(const Duration(seconds: 1))) &&
            dateT.isBefore(endWeek.add(const Duration(seconds: 1)));
      } else if (budgetDataResive["Period_Budget"] == "Monthly") {
        return dateT.month == now.month && dateT.year == now.year;
      } else if (budgetDataResive["Period_Budget"] == "Quarterly") {
        int quarterDateT = ((dateT.month - 1) / 3).floor() + 1;
        return dateT.year == now.year && quarterNow == quarterDateT;
      } else if (budgetDataResive["Period_Budget"] == "Yearly") {
        return dateT.year == now.year;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }).toList();
  for (int i = 0; i < compiareDateTrans.length; i++) {
    totalbudget = totalbudget + compiareDateTrans[i]["Amount_transactions"];
  }
  compiareDateTrans.sort((a, b) {
    DateTime start = DateTime.parse(a["Date"]);
    DateTime end = DateTime.parse(b["Date"]);
    return start.compareTo(end);
  });
  return (compiareDateTrans, totalbudget);
}

//------------------------------------------------------------(PopupMenuItem)
Widget popMenu(BuildContext context, String txt, IconData icon, Color color) {
  return Row(
    children: [
      Icon(icon, color: color),
      SizedBox(width: 8),
      Text(txt, style: TextStyle(color: context.exsecondaryContainer)),
    ],
  );
}

void messengerBar(
  BuildContext context,
  String txt,
  IconData icon,
  int durationSec,
) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              txt,
              style: const TextStyle(fontSize: 14, color: Colors.white),
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      dismissDirection: DismissDirection.horizontal,
      duration: Duration(seconds: durationSec),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      backgroundColor: const Color(0xf0000000).withValues(alpha: 0.8),
    ),
  );
}

//Drower
Widget devLO(String text, IconData icon, VoidCallback ontap) {
  return InkWell(
    onTap: ontap,
    child: Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: 50,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 14),
        ],
      ),
    ),
  );
}

//==========================================================================
Widget welcomeTitle(String title, String txt) {
  return Column(
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(txt, textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
      const SizedBox(height: 25),
    ],
  );
}

Widget welcomeButton(bool checkNext, String name, VoidCallback onpress) {
  return Column(
    children: [
      const SizedBox(height: 25),
      ElevatedButton(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(side: BorderSide.none),
          ),
        ),
        onPressed: checkNext ? null : onpress,
        child: Text(name, style: const TextStyle(fontSize: 16)),
      ),
    ],
  );
}
