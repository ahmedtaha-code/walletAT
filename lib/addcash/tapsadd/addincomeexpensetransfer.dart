import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/incomefile/add_content.dart';
import 'package:wallet/addcash/tapsadd/keyboardnumfile/calculator_helpers.dart.dart';
import 'package:wallet/addcash/tapsadd/keyboardnumfile/custom_keyboard.dart.dart';
import 'package:wallet/theme/extension.dart';

//==============================================================================================
//==============================================================================================
//=============================================(2)==============================================
//==============================================================================================
//==============================================================================================

class AddIncomeExpenseTransfer extends StatefulWidget {
  final int signMultiplier;
  final ValueNotifier<String> sharedTextKeyboardNumber;
  final ValueNotifier<String> sharedTextCategory;
  final ValueNotifier<IconData> sharedIconCategory;
  final ValueNotifier<Color> sharedColorCategory;
  final ValueNotifier<String> sharedTextAccountID;
  final ValueNotifier<String> sharedTextAccount;
  final ValueNotifier<String> sharedTextCurrencyAccount;
  final ValueNotifier<File?> sharedCameraOrGallary;
  final ValueNotifier<int?> sharedColorAccount;
  final ValueNotifier<int?> sharedIconAccount;
  final ValueNotifier<String?> discribtionMoreDitailsdata;
  final ValueNotifier<DateTime?> dateMoreDitailsdata;
  final ValueNotifier<DateTime?> timeMoreDitailsdata;

  const AddIncomeExpenseTransfer({
    super.key,
    required this.signMultiplier,
    required this.sharedTextKeyboardNumber,
    required this.sharedTextCategory,
    required this.sharedTextAccountID,
    required this.sharedIconCategory,
    required this.sharedColorCategory,
    required this.sharedTextAccount,
    required this.sharedTextCurrencyAccount,
    required this.sharedCameraOrGallary,
    required this.sharedColorAccount,
    required this.sharedIconAccount,
    required this.discribtionMoreDitailsdata,
    required this.dateMoreDitailsdata,
    required this.timeMoreDitailsdata,
  });

  @override
  State<AddIncomeExpenseTransfer> createState() =>
      _AddIncomeExpenseTransferState();
}

class _AddIncomeExpenseTransferState extends State<AddIncomeExpenseTransfer> {
  @override
  void initState() {
    super.initState();
    widget.sharedTextKeyboardNumber.addListener(_onTextChanged);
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
    widget.sharedTextKeyboardNumber.removeListener(_onTextChanged);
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

  //----------------------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF26384A).withValues(alpha: 0.2),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 20.0,
            ),
            child: Container(
              height: 130,
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    widget.sharedTextCurrencyAccount.value,
                    style: context.exdisplayLarge,
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      getFormattedText(
                        widget.sharedTextKeyboardNumber.value,
                        widget.signMultiplier,
                        true,
                      ),
                      style: TextStyle(
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                        color: widget.signMultiplier < 0
                            ? const Color(0xffF44336)
                            : context.exsecondaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AddContent(
            sharedTextCategory: widget.sharedTextCategory,
            sharedIconCategory: widget.sharedIconCategory,
            sharedColorCategory: widget.sharedColorCategory,
            sharedTextAccount: widget.sharedTextAccount,
            sharedTextAccountID: widget.sharedTextAccountID,
            sharedTextCurrencyAccount: widget.sharedTextCurrencyAccount,
            sharedCameraOrGallary: widget.sharedCameraOrGallary,
            sharedColorAccount: widget.sharedColorAccount,
            sharedIconAccount: widget.sharedIconAccount,
            discribtionMoreDitailsdata: widget.discribtionMoreDitailsdata,
            dateMoreDitailsdata: widget.dateMoreDitailsdata,
            timeMoreDitailsdata: widget.timeMoreDitailsdata,
          ),
          CustomKeyboard(
            onKeyboardTap: (value) {
              widget.sharedTextKeyboardNumber.value = handleKeyboardTap(
                widget.sharedTextKeyboardNumber.value,
                value,
              );
            },
            onLeftButtonTap: () {
              widget.sharedTextKeyboardNumber.value = handleLeftButtonTap(
                widget.sharedTextKeyboardNumber.value,
              );
            },
            onRightButtonTap: () {
              widget.sharedTextKeyboardNumber.value = handleRightButtonTap(
                widget.sharedTextKeyboardNumber.value,
              );
            },
          ),
        ],
      ),
    );
  }
}
