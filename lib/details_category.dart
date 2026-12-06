import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/addcash/walletadd.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/image_category.dart';
import 'package:wallet/theme/extension.dart';

class DetailsCategory extends StatefulWidget {
  final dynamic dataCategory;
  final String nameWallet;
  final String idAccoutWallet;
  const DetailsCategory({
    super.key,
    required this.dataCategory,
    required this.nameWallet,
    required this.idAccoutWallet,
  });

  @override
  State<DetailsCategory> createState() => _DetailsCategoryState();
}

class _DetailsCategoryState extends State<DetailsCategory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          widget.dataCategory["category"] == "Goal"
              ? SizedBox.shrink()
              : IconButton(
                  onPressed: () async {
                    final resultEdit = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Walletadd(
                          editTrans: widget.dataCategory,
                          idAccountEdit: widget.idAccoutWallet,
                        ),
                      ),
                    );
                    if (resultEdit != null && context.mounted) {
                      if (resultEdit.$1 == true && resultEdit.$2 == false) {
                        List? data = await getData();
                        if (data != [] || data.isNotEmpty) {
                          for (var dat in data) {
                            List account = dat["Account"];
                            for (var acco in account) {
                              if (acco["id"] == widget.idAccoutWallet) {
                                for (var tras in acco["transactions"]) {
                                  if (tras["transaction_id"] ==
                                      widget.dataCategory["transaction_id"]) {
                                    widget.dataCategory.clear();
                                    widget.dataCategory.addAll(tras);
                                    setState(() {});
                                    break;
                                  }
                                }
                              }
                            }
                          }
                        }
                      } else {
                        Navigator.pop(context);
                      }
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
                      "Do you really want to delete this Category?",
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
                  "Category Deleted successfully",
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
          //-------------------------------------------------
          Container(
            margin: const EdgeInsets.only(top: 15),
            padding: const EdgeInsets.all(15),
            color: context.exprimaryContainer,
            //height: 100,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //--------------------------------------Title
                    Container(
                      margin: const EdgeInsets.only(
                        right: 15,
                        bottom: 15,
                        top: 15,
                      ),
                      decoration: BoxDecoration(
                        color: Color(widget.dataCategory["category_Color"]),
                        shape: BoxShape.circle,
                      ),

                      height: 50,
                      width: 50,
                      child: Icon(
                        iconMapping[widget.dataCategory["category_Icon"]] ??
                            Icons.help_outline,
                        // IconData( widget.dataCategory["category_Icon"], fontFamily: "MaterialIcons", ),
                        size: 30,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          widget.dataCategory["category"],
                          style: TextStyle(
                            fontSize: 30,
                            color: context.exsecondaryContainer,
                          ),
                          maxLines: 1,
                        ),
                      ),
                    ),
                  ],
                ),
                widget.dataCategory["Camera_Gallery"] != ""
                    ? Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                opaque: false,
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        ImageCategory(
                                          widget.dataCategory["Camera_Gallery"],
                                        ),
                                transitionsBuilder:
                                    (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                      child,
                                    ) {
                                      return FadeTransition(
                                        opacity: animation,
                                        child: child,
                                      );
                                    },
                              ),
                            );
                          },
                          child: Image.file(
                            width: double.infinity,
                            height: 200,
                            File("${widget.dataCategory["Camera_Gallery"]}"),
                            fit: BoxFit.cover,
                            cacheWidth: 800, // Cache
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
                //======================================================================================
                //-------------------------------------Type
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    detailsTitleCategory("Type"),
                    Text(
                      widget.dataCategory["type"],
                      style: context.exdisplaySmall,
                    ),
                  ],
                ),

                //-------------------------------------Amount
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    detailsTitleCategory("Amount"),
                    Text(
                      widget.dataCategory["Amount_transactions"].toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: widget.dataCategory["Amount_transactions"] < 0
                            ? const Color(0xFFF44336)
                            : const Color(0xFF2196F3),
                      ),
                    ),
                  ],
                ),

                //-------------------------------------Date
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    detailsTitleCategory("Date"),
                    Text(
                      dateWidget(DateTime.parse(widget.dataCategory["Date"])),
                      // widget.dataCategory["Date"],
                      style: context.exdisplaySmall,
                    ),
                  ],
                ),

                //-------------------------------------time
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    detailsTitleCategory("Time"),
                    Text(
                      timeWidget(DateTime.parse(widget.dataCategory["time"])),
                      style: context.exdisplaySmall,
                    ),
                  ],
                ),
                //-------------------------------------Wallet
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    detailsTitleCategory("Wallet"),
                    Text(widget.nameWallet, style: context.exdisplaySmall),
                  ],
                ),
                //-------------------------------------Description
                widget.dataCategory["Description_transactions"] != ""
                    ? Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              detailsTitleCategory("Description"),
                              Expanded(
                                child: Text(
                                  widget
                                      .dataCategory["Description_transactions"],

                                  style: context.exdisplaySmall,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      )
                    : const SizedBox.shrink(),
                //-------------------------------------location
                widget.dataCategory["location"]["place_name"] == null
                    ? const SizedBox.shrink()
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          detailsTitleCategory("Location "),
                          Expanded(
                            child: Text(
                              widget.dataCategory["location"]["place_name"],
                              style: context.exdisplaySmall,
                            ),
                          ),
                        ],
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
