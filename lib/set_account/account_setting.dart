import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/icons_num/iconsnum.dart';
import 'package:wallet/theme/extension.dart';

class AccountSetting extends StatefulWidget {
  const AccountSetting({super.key});

  @override
  State<AccountSetting> createState() => _AccountSettingState();
}

class _AccountSettingState extends State<AccountSetting> {
  List? data;

  bool loadData = true;

  Future<void> loadAccounts() async {
    try {
      data = await getData();
    } catch (e) {
      data = [];
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    }
    loadData = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadAccounts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          ElevatedButton(
            onPressed: () {
              messengerBar(context, "Deleted Account", Icons.info, 1);
            },
            child: const Text("Test"),
          ),
        ],
      ),
      body: loadData
          ? const CircularProgressIndicator()
          : data!.isEmpty || data == []
          ? noData2(
              context,
              Icons.account_balance_outlined, //account_balance_wallet_outlined,
              'No accounts added yet',
              'Add your accounts to track your balances.',
            )
          : ListView.builder(
              itemCount: data!.length,
              itemBuilder: (context, index) => Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  leading: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Color(data![index]["Account"][0]["Color_Sub"]),
                      shape: BoxShape.circle,
                    ),
                    child:
                        //  Icon( IconData( data![index]["Account"][0]["Icon_Sub"], fontFamily: 'MaterialIcons', ), color: const Color(0xffffffff), ),
                        Icon(
                          iconMapping[data![index]["Account"][0]["Icon_Sub"]] ??
                              Icons.help_outline,
                          color: const Color(0xffffffff),
                        ),
                  ),
                  title: Text(
                    data![index]["Account"][0]["Name_Account"],
                    style: context.exlabelSmall,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${data![index]["Currency"]} ${data![index]["Account"][0]["Amount"]}",
                        style: context.exlabelSmall,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      data![index]["Account"][0]["Bank_Num"] < 0
                          ? const SizedBox.shrink()
                          : Text(
                              "Credit Card : ${data![index]["Account"][0]["Bank_Num"]}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                    ],
                  ),
                  trailing: SizedBox(
                    // color: Colors.amber,
                    width: 100,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddAcount(editAccount: data![index]),
                              ),
                            );
                            await loadAccounts();
                          },
                          icon: const Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () async {
                            final result = await showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text(
                                    "Do you really want to delete this Account?",
                                    style: context.exdisplayMedium,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (result != null && result == true) {
                              await removeAccountAndImg(index);
                              await loadAccounts();

                              if (context.mounted) {
                                messengerBar(
                                  context,
                                  "Account Deleted successfully",
                                  Icons.delete,
                                  1,
                                );
                              }

                              setState(() {});
                            }
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
