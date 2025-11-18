import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';

class CategorySelectorDialog extends StatefulWidget {
  final List<String> allCategories;
  final List<String> selectedCategories;
  final Function(List<String>) onApply;

  const CategorySelectorDialog({
    super.key,
    required this.allCategories,
    required this.selectedCategories,
    required this.onApply,
  });

  @override
  State<CategorySelectorDialog> createState() => _CategorySelectorDialogState();
}

class _CategorySelectorDialogState extends State<CategorySelectorDialog> {
  late TextEditingController _searchController;
  late List<String> filteredCategories;
  late List<String> selectedCategories;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    filteredCategories = [...widget.allCategories];
    selectedCategories = [...widget.selectedCategories];
  }

  void _filter(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredCategories = [...widget.allCategories];
      } else {
        filteredCategories = widget.allCategories
            .where((cat) => cat.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _addNewCategory(String category) {
    if (!widget.allCategories.contains(category)) {
      setState(() {
        widget.allCategories.add(category);
        selectedCategories.add(category);
        _searchController.clear();
        _filter('');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 450,
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text("Select Category", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                )
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _searchController,
              onChanged: _filter,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search Category',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text("Add New Category", style: TextStyle(color: Colors.green)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                  onPressed: () {
                    final newCategory = _searchController.text.trim();
                    if (newCategory.isNotEmpty) _addNewCategory(newCategory);
                  },
                )
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filteredCategories.isEmpty
                  ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.search_off, size: 48, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No Result Found', style: TextStyle(color: Colors.grey)),
                ],
              )
                  : ListView.builder(
                itemCount: filteredCategories.length,
                itemBuilder: (context, index) {
                  final category = filteredCategories[index];
                  final isSelected = selectedCategories.contains(category);
                  return CheckboxListTile(
                    value: isSelected,
                    checkColor: Colors.white,
                    activeColor: Colors.green,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          selectedCategories.add(category);
                        } else {
                          selectedCategories.remove(category);
                        }
                      });
                    },
                    title: Text(category),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            CustomButton(
                text: "Apply",
                width: isTablet ? 450 : 320.w,
                onPressedAsync: ()async{
                  widget.onApply(selectedCategories);
                }
            ),
          ],
        ),
      ),
    );
  }
}
