import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:wallet/add_all/add_acount.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/theme/extension.dart';
import 'package:wallet/welcome/welcome_amount.dart';

class WelcomeCurrency extends StatefulWidget {
  final String nameAccount;

  const WelcomeCurrency({super.key, required this.nameAccount});

  @override
  State<WelcomeCurrency> createState() => _WelcomeCurrencyState();
}

class _WelcomeCurrencyState extends State<WelcomeCurrency> {
  Map<String, String>? selectedCurrency;
  String? selectedCurrencyString;
  String? selectedCountryString;
  @override
  void initState() {
    selectedCurrency = currencies[0];
    selectedCurrencyString = selectedCurrency!["code"];
    selectedCountryString = selectedCurrency!["country"];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            welcomeTitle("Select Currency", "What is your favourite currency?"),
            DropdownSearch<Map<String, String>>(
              //-------------------------(DropdownSearch)
              popupProps: PopupProps.modalBottomSheet(
                showSearchBox: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    labelStyle: const TextStyle(color: Colors.grey),
                    labelText: 'Search Currency or Country ...',
                    prefixIcon: const Icon(Icons.search, color: Colors.blue),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                itemBuilder: (context, item, isDisabled, isSelected) {
                  return ListTile(
                    title: Text(
                      "${item['code']}  -  ${item['country']}",
                      style: TextStyle(
                        color: context.exsecondaryContainer,
                        fontSize: 16,
                      ),
                    ),
                  );
                },
                containerBuilder: (context, child) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),
                      Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: const Color(0xFF757575),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      Expanded(child: child),
                    ],
                  );
                },
              ),
              items: (filter, loadProps) => currencies,
              compareFn: (item1, item2) => item1["code"] == item2["code"],
              selectedItem: selectedCurrency,
              itemAsString: (Map<String, String> item) =>
                  "${item['code']} - ${item['country']}",
              onSelected: (Map<String, String>? value) {
                if (value != null) {
                  selectedCurrencyString = value["code"];
                  selectedCurrency = value;
                  selectedCountryString = value["country"];
                }
              },
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            welcomeButton(false, "Next", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WelcomeAmount(
                    nameAccountSave: widget.nameAccount,
                    currencySave: selectedCurrencyString!,
                    countrySave: selectedCountryString!,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
