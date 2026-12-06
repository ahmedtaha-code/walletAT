import 'package:flutter/material.dart';
import 'package:wallet/addcash/tapsadd/incomefile/mapcategories.dart';
import 'package:wallet/theme/extension.dart';

class CheckboxCategories extends StatefulWidget {
  final Map resultCategories;
  const CheckboxCategories({super.key, required this.resultCategories});

  @override
  State<CheckboxCategories> createState() => _CheckboxCategoriesState();
}

class _CheckboxCategoriesState extends State<CheckboxCategories> {
  @override
  void initState() {
    super.initState();
    _initializeSelections();
  }

  void _initializeSelections() {
    if (widget.resultCategories.isEmpty) {
      _isSelectAllActive = true;
      return;
    }

    _isSelectAllActive = false;
    _selectedSubcategories.clear();

    widget.resultCategories.forEach((categoryName, categoryData) {
      if (categoryData is Map && categoryData.containsKey("subcategories")) {
        List subcategories = categoryData["subcategories"];
        for (var sub in subcategories) {
          if (sub is Map && sub.containsKey("name")) {
            String subName = sub["name"];
            String key = "$categoryName::$subName";
            _selectedSubcategories.add(key);
          }
        }
      }
    });

    _checkIfAllSelected();

    if (_selectedSubcategories.isEmpty && !_isSelectAllActive) {
      _isSelectAllActive = true;
    }
  }

  void _checkIfAllSelected() {
    int totalCount = _getTotalSubcategoriesCount();
    if (_selectedSubcategories.length == totalCount && totalCount > 0) {
      _isSelectAllActive = true;
      _selectedSubcategories.clear();
    }
  }

  int _getTotalSubcategoriesCount() {
    int total = 0;
    categoriesData.forEach((categoryName, categoryData) {
      List subcategories = categoryData["subcategories"];
      total += subcategories.length;
    });
    return total;
  }

  bool _isSelectAllActive = true;
  final Set<String> _selectedSubcategories = {};

  bool _isItemChecked(String key) {
    if (_isSelectAllActive) return false;
    return _selectedSubcategories.contains(key);
  }

  bool _isCategoryChecked(String categoryName, List subcategories) {
    if (_isSelectAllActive) return false;
    if (subcategories.isEmpty) return false;
    return subcategories.every(
      (sub) => _selectedSubcategories.contains("$categoryName::${sub["name"]}"),
    );
  }

  String _getCategoryStatusText(String categoryName, List subcategories) {
    if (_isSelectAllActive) return ""; // return "All"

    int selectedCount = 0;
    for (var sub in subcategories) {
      String key = "$categoryName::${sub["name"]}";
      if (_selectedSubcategories.contains(key)) {
        selectedCount++;
      }
    }

    if (selectedCount == 0) {
      return "";
    } else if (selectedCount == subcategories.length) {
      return "All";
    } else {
      return "$selectedCount";
    }
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      _isSelectAllActive = true;
      _selectedSubcategories.clear();
    });
  }

  void _toggleCategory(String categoryName, List subcategories, bool? value) {
    setState(() {
      if (_isSelectAllActive) {
        _isSelectAllActive = false;
        _selectedSubcategories.clear();
      }

      for (var sub in subcategories) {
        String key = "$categoryName::${sub["name"]}";
        if (value == true) {
          _selectedSubcategories.add(key);
        } else {
          _selectedSubcategories.remove(key);
        }
      }

      if (_selectedSubcategories.isEmpty) {
        _isSelectAllActive = true;
      }
    });
  }

  void _toggleSubcategory(String key, bool? value) {
    setState(() {
      if (_isSelectAllActive) {
        _isSelectAllActive = false;
        _selectedSubcategories.clear();
      }

      if (value == true) {
        _selectedSubcategories.add(key);
      } else {
        _selectedSubcategories.remove(key);
      }

      if (_selectedSubcategories.isEmpty) {
        _isSelectAllActive = true;
      }
    });
  }

  int count = 0;
  bool? allCategories;
  Map<String, dynamic> _buildHierarchicalOutput() {
    count = 0;

    Map<String, dynamic> result = {};
    if (_isSelectAllActive) {
      allCategories = true;
    } else {
      allCategories = false;
    }
    categoriesData.forEach((categoryName, categoryData) {
      List subcategoriesList = categoryData["subcategories"];
      List<Map<String, dynamic>> matchedSubs = [];
      for (var sub in subcategoriesList) {
        String subName = sub["name"];
        String key = "$categoryName::$subName";
        if (_isSelectAllActive || _selectedSubcategories.contains(key)) {
          count++;
          matchedSubs.add({"name": subName});
        }
      }
      if (matchedSubs.isNotEmpty) {
        result[categoryName] = {"subcategories": matchedSubs};
      }
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Categories"),
        actions: [
          ElevatedButton(
            onPressed: () {
              Map<String, dynamic> hierarchicalData =
                  _buildHierarchicalOutput();

              Navigator.pop(context, (hierarchicalData, count, allCategories));
            },
            child: const Text("Save"),
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          CheckboxListTile(
            side: BorderSide(color: context.exsecondaryContainer),
            title: Text(
              "Select All",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: context.exsecondaryContainer,
              ),
            ),
            value: _isSelectAllActive,
            onChanged: _toggleSelectAll,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: const Color(0xFF2196F3),
          ),
          const Divider(),

          ...categoriesData.entries.map((entry) {
            String categoryName = entry.key;
            var categoryData = entry.value;
            List subcategories = categoryData["subcategories"];
            Color categoryColor = categoryData["color"] as Color;
            IconData categoryIcon = categoryData["icon"] as IconData;

            bool isCategoryChecked = _isCategoryChecked(
              categoryName,
              subcategories,
            );

            String statusText = _getCategoryStatusText(
              categoryName,
              subcategories,
            );

            return ExpansionTile(
              iconColor: const Color(0xff9C27B0),
              collapsedIconColor: const Color(0xff9E9E9E),
              leading: Icon(categoryIcon, color: categoryColor),
              title: Row(
                children: [
                  Checkbox(
                    // activeColor: Colors.purple,
                    // checkColor: Colors.white,
                    side: BorderSide(color: context.exsecondaryContainer),
                    value: isCategoryChecked,
                    onChanged: (bool? value) {
                      _toggleCategory(categoryName, subcategories, value);
                    },
                  ),
                  Expanded(
                    child: Text(
                      categoryName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: context.exsecondaryContainer,
                      ),
                    ),
                  ),

                  if (statusText.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: statusText == "All"
                            ? const Color(0xFF2196F3).withValues(alpha: 0.1)
                            : const Color(0xff9E9E9E).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          color: statusText == "All"
                              ? const Color(0xFF2196F3)
                              : const Color(0xff616161),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              children: subcategories.map<Widget>((sub) {
                String subName = sub["name"];
                String key = "$categoryName::$subName";
                bool isSelected = _isItemChecked(key);
                IconData subIcon = sub["icon"] as IconData;

                return Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: CheckboxListTile(
                    side: BorderSide(color: context.exsecondaryContainer),
                    secondary: Icon(subIcon, size: 20, color: categoryColor),
                    title: Text(
                      subName,
                      style: TextStyle(color: context.exsecondaryContainer),
                    ),
                    value: isSelected,
                    onChanged: (bool? value) {
                      _toggleSubcategory(key, value);
                    },
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
