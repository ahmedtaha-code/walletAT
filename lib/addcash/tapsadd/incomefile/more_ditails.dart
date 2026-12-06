import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';

class MoreDitails extends StatefulWidget {
  final String? discribtionMoreDitailsdata;
  final DateTime? dateMoreDitailsdata;
  final DateTime? timeMoreDitailsdata;
  const MoreDitails({
    super.key,
    required this.discribtionMoreDitailsdata,
    required this.dateMoreDitailsdata,
    required this.timeMoreDitailsdata,
  });

  @override
  State<MoreDitails> createState() => _MoreDitailsState();
}

class _MoreDitailsState extends State<MoreDitails> {
  //---
  TextEditingController textEditingControllerDate = TextEditingController();
  TextEditingController textEditingControllerTime = TextEditingController();
  TextEditingController textEditingControllerDiscribtion =
      TextEditingController();
  @override
  void initState() {
    super.initState();
    timeNowNew = DateTime.now();
    dateNowNew = DateTime.now();
    //=====
    if (widget.discribtionMoreDitailsdata!.isNotEmpty ||
        widget.discribtionMoreDitailsdata != null) {
      textEditingControllerDiscribtion.text =
          widget.discribtionMoreDitailsdata!;
    }
    if (widget.dateMoreDitailsdata != null) {
      dateNowNew = widget.dateMoreDitailsdata!;
    }
    if (widget.timeMoreDitailsdata != null) {
      timeNowNew = widget.timeMoreDitailsdata!;
    }

    //===========

    textEditingControllerDate.text = dateWidget(dateNowNew);
    //==
    textEditingControllerTime.text = timeWidget(timeNowNew);
  }

  @override
  void dispose() {
    textEditingControllerDate.dispose();
    textEditingControllerTime.dispose();
    textEditingControllerDiscribtion.dispose();
    super.dispose();
  }

  late DateTime dateNowNew;
  late DateTime timeNowNew;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("More Details"),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, (
                textEditingControllerDiscribtion.text.trim(),
                dateNowNew,
                timeNowNew,
              ));
            },
            child: const Text("Save"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              //============================================================Date
              addAccountText(context, "Date", Icons.date_range),
              TextField(
                controller: textEditingControllerDate,
                readOnly: true,

                // keyboardType: TextInputType.number,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: dateNowNew,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),

                    helpText: 'Date',
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                    //barrierColor: Colors.amber,
                  );
                  if (pickedDate != null) {
                    dateNowNew = pickedDate;
                    textEditingControllerDate.text = dateWidget(dateNowNew);
                  }
                  //showDatePicker
                },
              ),
              //============================================================Time
              addAccountText(context, "Time", Icons.date_range),
              TextField(
                controller: textEditingControllerTime,
                readOnly: true,

                // keyboardType: TextInputType.number,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return SimpleDialog(
                        children: [
                          SizedBox(
                            height: 300,
                            width: 300,
                            child: CupertinoDatePicker(
                              showTimeSeparator: true,
                              mode: CupertinoDatePickerMode.time,
                              onDateTimeChanged: (DateTime newDate) {
                                timeNowNew = newDate;
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  textEditingControllerTime.text = timeWidget(
                                    timeNowNew,
                                  );
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  "Ok",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              //============================================================Discribtion
              addAccountText(context, "Discribtion", Icons.date_range),
              TextField(
                controller: textEditingControllerDiscribtion,
                //readOnly: true,
                // keyboardType: TextInputType.number,
                minLines: 1,
                maxLines: 10,
                decoration: const InputDecoration(hintText: "Discribtion"),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
