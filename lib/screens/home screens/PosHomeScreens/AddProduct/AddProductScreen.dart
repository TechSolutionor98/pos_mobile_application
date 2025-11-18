import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/customs/customtextfeild.dart';
import 'package:tech_solutionor_pos/customs/dialogue/CategorySelectorDialog.dart';
import 'package:tech_solutionor_pos/customs/dialogue/UnitSelectorDialog.dart';

class AddProductScreen extends StatefulWidget {
  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _hsnCodeController = TextEditingController();
  final TextEditingController _salePriceController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  final TextEditingController _purchasePriceController = TextEditingController();
  final TextEditingController _openingStockController = TextEditingController();
  final TextEditingController _stockDateController = TextEditingController(text: DateFormat('dd/MM/yyyy').format(DateTime.now()));
  final TextEditingController _pricePerUnitController = TextEditingController();
  final TextEditingController _minStockQtyController = TextEditingController();
  final TextEditingController _itemLocationController = TextEditingController();



  String _discountType = 'Percentage';
  String _taxRate = 'None';
  String _taxOption = 'Without Tax';

  final List<String> _allCategories = ['Perfumes', 'Al Jamal']; // You can fetch from DB/API
  List<String> _selectedCategories = [];
  final Map<String, String> taxRates = {
    'None': '0.0',
    'Exempted': '0.0',
    'GST@0%': '0.0',
    'IGST@0%': '0.0',
    'GST@0.25%': '0.25',
    'IGST@0.25%': '0.25',
    'GST@3%': '3.0',
    'IGST@3%': '3.0',
    'GST@5%': '5.0',
    'IGST@5%': '5.0',
    'GST@12%': '12.0',
    'IGST@12%': '12.0',
    'GST@18%': '18.0',
    'IGST@18%': '18.0',
    'GST@28%': '28.0',
    'IGST@28%': '28.0',
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text('Add Item'),
            centerTitle: true,
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          body: Column(
            children: [
              // === Static Form Fields (Non-scrollable) ===
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Item Name + Select Unit (Stacked)
                    Stack(
                      children: [
                        CustomTextField(
                          controller: _itemNameController,
                          hintText: "Item Name",
                          borderRadius: 4,
                          keyboardType: TextInputType.text,
                          // width: double.infinity,
                          width: isTablet ? 450 : 320.w,

                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          bottom: 8,
                          child: CustomButton(
                            text: "Select unit",
                            onPressedAsync: () async {
                              await showDialog(
                                context: context,
                                builder: (context) => UnitSelectorDialog(
                                  selectedPrimary: null, // or pass current value
                                  selectedSecondary: null,
                                  onSave: (primary, secondary) {                                    // Handle selected unit values
                                    print('Primary: $primary, Secondary: $secondary');
                                    // Optionally update your controller or state
                                  },
                                ),
                              );
                            },
                            width: 120,
                            txtsize: 12,
                            height: 60,
                            bcolor: Colors.green.shade50,
                            fcolor: Colors.green,
                            bordercolor: Colors.green.shade50,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _barcodeController,
                      hintText: "Item Code/ Barcode",
                      keyboardType: TextInputType.number,
                      width: isTablet ? 450 : 320.w,
                      borderRadius: 4,
                    ),
                    const SizedBox(height: 12),
                    Stack(
                      children: [
                       CustomTextField(
                        controller: _categoryController,
                        hintText: "Item Category",
                        readOnly: true,
                         width: isTablet ? 450 : 320.w,
                         borderRadius: 4,
                       ),
                        Positioned(
                          right: 8,
                          top: 8,
                          bottom: 8,
                          child: CustomButton(
                            text: "Category",
                            icon: Icons.add_circle,
                            onPressedAsync: () async {
                              await showDialog(
                                context: context,
                                builder: (context) {
                                  return CategorySelectorDialog(
                                    allCategories: _allCategories,
                                    selectedCategories: _selectedCategories,
                                    onApply: (selected) {
                                      setState(() {
                                        _selectedCategories = selected;
                                        _categoryController.text = _selectedCategories.join(', ');
                                      });
                                      Navigator.of(context).pop(); // Close the dialog
                                    },
                                  );
                                },
                              );
                            },
                            width: 130,
                            txtsize: 12,
                            height: 60,
                            bcolor: Colors.green.shade50,
                            fcolor: Colors.green,
                            bordercolor: Colors.green.shade50,
                          ),
                        ),
                      ]
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _hsnCodeController,
                      hintText: "HSN/SAC Code",
                      keyboardType: TextInputType.number,
                      width: isTablet ? 450 : 320.w,
                      borderRadius: 4,
                      suffixIcon: Icon(Icons.search, color: Colors.green),
                    ),
                  ],
                ),
              ),

              // === TabBar Header (Non-scrollable) ===
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(spreadRadius: 0.1, blurRadius: 1)],
                ),
                child: TabBar(
                  indicatorColor: Colors.green,
                  indicatorSize: TabBarIndicatorSize.tab,
                  controller: _tabController,
                  labelColor: Theme
                      .of(context)
                      .primaryColor,
                  tabs: const [
                    Tab(text: 'Pricing'),
                    Tab(text: 'Stock'),
                  ],
                ),
              ),

              // === TabBar Content (Scrollable Only) ===
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // PRICING TAB
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Sale Price", style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Divider(thickness: 2),
                          ),
                          // Sale Price + Tax Option
                          Stack(
                            children: [
                              CustomTextField(
                                controller: _salePriceController,
                                hintText: "Sale Price",
                                borderRadius: 4,
                                keyboardType: TextInputType.number,
                                width: isTablet ? 450 : 320.w,
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                bottom: 19,
                                child: Container(
                                  height: 50,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _taxOption,
                                      onChanged: (val) =>
                                          setState(() => _taxOption = val!),
                                      items: ['Without Tax', 'With Tax']
                                          .map((e) => DropdownMenuItem(value: e,
                                          child: Text(e,
                                              style: TextStyle(fontSize: 12))))
                                          .toList(),
                                      dropdownColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Stack(
                            children: [
                              CustomTextField(
                                width: isTablet ? 450 : 320.w,
                                controller: _discountController,
                                hintText: "Disc. On Sale Price",
                                keyboardType: TextInputType.number,
                                borderRadius: 4,
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                bottom: 19,
                                child: Container(
                                  height: 60,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _discountType,
                                      onChanged: (val) =>
                                          setState(() => _discountType = val!),
                                      items: ['Percentage', 'Amount']
                                          .map((e) => DropdownMenuItem(value: e,
                                          child: Text(e,
                                              style: TextStyle(fontSize: 12))))
                                          .toList(),
                                      dropdownColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 13),
                          Text("Purchase Price", style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Divider(thickness: 2),
                          ),
                          Stack(
                            children: [
                              CustomTextField(
                                controller: _purchasePriceController,
                                hintText: "Purchase Price",
                                borderRadius: 4,
                                keyboardType: TextInputType.number,
                                width: isTablet ? 450 : 320.w,
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                bottom: 19,
                                child: Container(
                                  height: 60,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: DropdownButtonHideUnderline(

                                    child: DropdownButton<String>(
                                      value: _taxOption,

                                      onChanged: (val) =>
                                          setState(() => _taxOption = val!),
                                      items: ['Without Tax', 'With Tax']
                                          .map((e) => DropdownMenuItem(value: e,
                                          child: Text(e,
                                              style: TextStyle(fontSize: 12))))
                                          .toList(),
                                      dropdownColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 13),
                          Text("Taxes", style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Divider(thickness: 2),
                          ),
                          Container(
                            height: 50,
                            width: isTablet ? 450 : 320.w,
                            child: ButtonTheme(
                              alignedDropdown: true,
                              child: DropdownButtonFormField<String>(
                                value: _taxRate,

                                onChanged: (val) => setState(() => _taxRate = val!),
                                items: taxRates.entries.map((entry) {
                                  return DropdownMenuItem(
                                    value: entry.key,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(entry.key),
                                        Text(entry.value),
                                      ],
                                    ),
                                  );
                                }).toList(),

                                dropdownColor: Colors.white,
                                decoration: InputDecoration(
                                  labelText: 'Tax Rate',

                                  labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: BorderSide(color: Colors.grey.shade400),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: BorderSide(color: Colors.black),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: BorderSide(color: Colors.black),
                                  ),
                                ),

                                isExpanded: true,
                                icon: Icon(Icons.arrow_drop_down),
                                style: TextStyle(fontSize: 15, color: Colors.black),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),

                    // STOCK TAB
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // Opening Stock (Full Width)
                          CustomTextField(
                            controller: _openingStockController,
                            borderRadius: 4,
                            hintText: "Ex: 300",
                            labelText: "Opening Stock",
                            keyboardType: TextInputType.number,
                            width: isTablet ? 450 : 320.w,

                          ),
                          const SizedBox(height: 20),

                          // As of Date + At Price/Unit
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: _stockDateController,
                                  borderRadius: 4,
                                  width: isTablet ? 450 : 320.w,
                                  hintText: "DD/MM/YYYY",
                                  labelText: "As of Date",
                                  suffixIcon: Icon(Icons.calendar_today),
                                  readOnly: true,
                                  onTap: ()async{
                                    final pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100)
                                    );
                                    if(pickedDate!=null){
                                      _stockDateController.text=DateFormat("dd/MM/yyyy").format(pickedDate);
                                    }
                                  },
                                )
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomTextField(
                                  controller: _pricePerUnitController,
                                  borderRadius: 4,
                                  width: isTablet ? 450 : 320.w,
                                  keyboardType: TextInputType.number,
                                  hintText: "Ex 2,000",
                                  labelText: "At Price/Unit",
                                )
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Min Stock Qty + Item Location
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  width: isTablet ? 450 : 320.w,

                                  controller: _minStockQtyController,
                                  borderRadius: 4,
                                  keyboardType: TextInputType.number,
                                  labelText: "Min Stock Qty",
                                  hintText: "Ex: 5",
                                )
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomTextField(
                                  controller: _itemLocationController,
                                  borderRadius: 4,
                                  width: isTablet ? 450 : 320.w,

                                  keyboardType: TextInputType.text,
                                  hintText: "Item Location",
                                )
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),

              // === Save Button (Sticky at bottom) ===
              Padding(
                padding: const EdgeInsets.all(16.0),
                child:
                  CustomButton(text: "Save",
                      onPressedAsync: ()async{},
                    width: isTablet ? 450 : 320.w,
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
