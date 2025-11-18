// UPDATED INVOICE SCREEN WITH CUSTOM INVOICE CARD CLASS

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:tech_solutionor_pos/Models/Invoice.dart';
import 'package:tech_solutionor_pos/Provider/DateRangeProvider.dart';
import 'package:tech_solutionor_pos/customs/InvoiceCard.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/DatePickerInvoice/DateRangePickerButton.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindInvoice/TotalSummaryScreen.dart';

class FindInvoiceScreen extends StatefulWidget {
  @override
  _FindInvoiceScreenState createState() => _FindInvoiceScreenState();
}

class _FindInvoiceScreenState extends State<FindInvoiceScreen> {
  String selectedFilter = 'all';
  String _searchBy = 'name'; // or 'number'
  DateTime selectedDate = DateTime.now();





  List<Invoice> invoices = [
    Invoice(
      id: '#1',
      customerName: 'ABC',
      type: 'sale',
      date: DateTime(2025, 6, 3),
      total: 4725,
      balance: 0,
      cashAmount: 2000.0,
      cardAmount: 2725.0,
    ),
    Invoice(
      id: '#2',
      customerName: 'EFG',
      type: 'expense',
      date: DateTime(2025, 6, 3),
      total: 20,
      balance: 0,
      cashAmount: 10.0,
      cardAmount: 10.0,
    ),
    Invoice(
      id: '#3',
      customerName: 'XYZ',
      type: 'purchase',
      date: DateTime(2025, 6, 3),
      total: 100,
      balance: 0,
      cashAmount: 40.0,
      cardAmount: 60.0,
    ),
    Invoice(
      id: '#4',
      customerName: 'MNO',
      type: 'sale',
      date: DateTime(2025, 6, 3),
      total: 500,
      balance: 0,
      cashAmount: 250.0,
      cardAmount: 250.0,
    ),
    Invoice(
      id: '#5',
      customerName: 'PQR',
      type: 'expense',
      date: DateTime(2025, 6, 3),
      total: 1000,
      balance: 0,
      cashAmount: 600.0,
      cardAmount: 400.0,
    ),
  ];

  String searchQuery = '';

  @override
  Widget build(BuildContext context) {

    final dateProvider = Provider.of<DateRangeProvider>(context);

    List<Invoice> filtered = invoices.where((inv) {
      bool matchesType = selectedFilter == 'all' || inv.type == selectedFilter;

      bool matchesSearch = _searchBy == 'name'
          ? inv.customerName.toLowerCase().contains(searchQuery)
          : inv.id.toLowerCase().contains(searchQuery);

      bool matchesDateRange = true;
      if (dateProvider.startDate != null && dateProvider.endDate != null) {
        DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

        DateTime invDate = dateOnly(inv.date);
        DateTime start = dateOnly(dateProvider.startDate!);
        DateTime end = dateOnly(dateProvider.endDate!);

        matchesDateRange =
            (invDate.isAtSameMomentAs(start) || invDate.isAtSameMomentAs(end)) ||
                (invDate.isAfter(start) && invDate.isBefore(end));

      }

      return matchesType && matchesSearch && matchesDateRange;
    }).toList();

// Filtered invoice list already available
    int totalInvoices = filtered.length;

    double totalAmount = filtered.fold(0.0, (sum, i) => sum + i.total);

    double cashInHand = filtered.fold(0.0, (sum, i) => sum + i.cashAmount);

    double cashInBank = filtered.fold(0.0, (sum, i) => sum + i.cardAmount);

    double dueBalance = filtered.fold(0.0, (sum, i) => sum + i.balance);

    double returnAmount = 0.0; // Placeholder until return logic is added


// Expense logic
    bool isExpense = selectedFilter == 'expense';
    double expenses = filtered
        .where((i) => i.type == 'expense')
        .fold(0.0, (sum, i) => sum + i.total);

// Sales and Purchases for "All"
    double sale = selectedFilter == 'all'
        ? filtered.where((i) => i.type == 'sale').fold(0.0, (sum, i) => sum + i.total)
        : 0.0;

    double purchase = selectedFilter == 'all'
        ? filtered.where((i) => i.type == 'purchase').fold(0.0, (sum, i) => sum + i.total)
        : 0.0;

    double expense = selectedFilter == 'all'
        ? filtered.where((i) => i.type == 'expense').fold(0.0, (sum, i) => sum + i.total)
        : 0.0;

// Title formatting
    String screenTitle = selectedFilter == 'all'
        ? 'All'
        : selectedFilter.capitalize(); // Assume you’ve defined capitalize()



    final isTablet = MediaQuery.of(context).size.width > 600;

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(90.h),
            child: AppBar(
              backgroundColor: Colors.green,
              automaticallyImplyLeading: false,
              flexibleSpace: Padding(
                padding: EdgeInsets.only(top: 10.h, left: 10.w, right: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row 1: Back + Search + Toggle
                    Row(
                      children: [
                        // Back Button
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 10.h),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                            elevation: 3,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back, size: 18, color: Colors.white),
                          label: Text(
                            "Back",
                            style: TextStyle(fontSize: isTablet ? 15 : 13.sp, color: Colors.white, fontFamily: "poppins"),
                          ),
                        ),

                        SizedBox(width: 8.w),

                        // Search Field
                        Expanded(
                          child: Container(
                            height: 40.h,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: TextField(
                                key: ValueKey(_searchBy),
                                style: TextStyle(color: Colors.black, fontSize:isTablet? 16: 12.sp),
                                keyboardType: _searchBy == "name" ? TextInputType.text : TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: _searchBy == 'name' ? 'Search by name' : 'Search by number',
                                  hintStyle: TextStyle(color: Colors.grey, fontSize: isTablet? 16:12.sp),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                                ),
                                onChanged: (val) {
                                  setState(() {
                                    searchQuery = val.toLowerCase();
                                  });
                                },
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 8.w),

                        // Toggle Buttons
                        Container(
                          height: 30.h,
                          width: 62.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: Colors.white),
                          ),
                          child: ToggleButtons(
                            constraints: BoxConstraints(minWidth: 30.w, minHeight: 30.h),
                            borderColor: Colors.transparent,
                            selectedBorderColor: Colors.white,
                            borderWidth: 0,
                            selectedColor: Colors.green,
                            fillColor: Colors.white,
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            isSelected: [_searchBy == 'name', _searchBy == 'number'],
                            onPressed: (int index) {
                              setState(() {
                                _searchBy = index == 0 ? 'name' : 'number';
                              });
                            },
                            children: const [
                              Icon(Icons.person, size: 20),
                              Icon(Icons.numbers, size: 20),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Row 2: Date Range Picker aligned right
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 0.h),
                        child: Align(
                          alignment: Alignment.center,
                          child: const DateRangePickerButton(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          body: Column(
            children: [
              SizedBox(height: 10,),
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: _buildFilter('all', "assets/icons/list.png")),
                      Expanded(child: _buildFilter('sale', "assets/icons/sale.png")),
                      Expanded(child: _buildFilter('purchase', "assets/icons/purchase.png")),
                      Expanded(child: _buildFilter('expense', "assets/icons/expense.png")),
                    ],
                  ),
                ),
              ),
        
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(10),
                  children: filtered
                      .where((inv) =>
                  inv.customerName.toLowerCase().contains(searchQuery) ||
                      inv.id.toLowerCase().contains(searchQuery))
                      .map((invoice) => InvoiceCard(invoice: invoice))
                      .toList(),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.1),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (selectedFilter == 'all') ...[
                      Row(
                        children: [
                          Icon(Icons.arrow_circle_up, color: Colors.green),
                          SizedBox(width: 8),
                          Text("Sales:", style: TextStyle(fontWeight: FontWeight.w600)),
                          Spacer(),
                          Text(
                            '${sale.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(Icons.shopping_cart, color: Colors.red),
                          SizedBox(width: 8),
                          Text("Purchases:", style: TextStyle(fontWeight: FontWeight.w600)),
                          Spacer(),
                          Text(
                            '${purchase.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(Icons.money_off, color: Colors.orange),
                          SizedBox(width: 8),
                          Text("Expenses:", style: TextStyle(fontWeight: FontWeight.w600)),
                          Spacer(),
                          Text(
                            '${expense.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.orange.shade800, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Divider(height: 12),
                    ],
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TotalSummaryScreen(
                              title: screenTitle,
                              totalInvoices: totalInvoices,
                              totalAmount: totalAmount,
                              cashInHand: isExpense ? 0 : cashInHand,
                              cashInBank: isExpense ? 0 : cashInBank,
                              dueBalance: isExpense ? 0 : dueBalance,
                              returnAmount: isExpense ? 0 : returnAmount,
                              expenses: expenses,
                              isExpense: isExpense,
                              saleTotal: sale,
                              purchaseTotal: purchase,
                              expenseTotal: expense,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.monetization_on, color: Colors.green.shade800),
                            SizedBox(width: 8),
                            Text("Total:", style: TextStyle(fontWeight: FontWeight.w700)),
                            Spacer(),
                            Text(
                              '${selectedFilter == 'all'
                                  ? (sale - (purchase + expense)).toStringAsFixed(2)
                                  : totalAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
        
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilter(String type, String imagePath) {
    bool isSelected = selectedFilter == type;
    return InkWell(
      onTap: () => setState(() => selectedFilter = type),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? Colors.green : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              height: 30,
            ),
            SizedBox(height: 4),
            Text(
              type.toUpperCase(),
              style: TextStyle(
                color: isSelected ? Colors.green : Colors.grey,
                fontWeight: FontWeight.w500,
                fontSize: 12
              ),
            ),
          ],
        ),
      ),
    );
  }

}


extension DateFormatter on DateTime {
  String toShortDateString() {
    return '${this.day} ${_monthName(this.month)}, ${this.year}';
  }



  String _monthName(int m) => [
    '',
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ][m];


}

extension StringCasingExtension on String {
  String capitalize() => '${this[0].toUpperCase()}${substring(1)}';
}
