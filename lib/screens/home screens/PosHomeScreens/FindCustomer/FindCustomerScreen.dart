import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindCustomer/AddCustomerScreen.dart';

class FindCustomerScreen extends StatefulWidget {
  @override
  _FindCustomerScreenState createState() => _FindCustomerScreenState();
}

class _FindCustomerScreenState extends State<FindCustomerScreen> {
  final TextEditingController searchController = TextEditingController();
  String selectedFilter = 'All';

  // Sample customer data with enhanced details
  List<Map<String, dynamic>> customers = [
    {
      'name': 'John Doe',
      'mobile': '+971 50 123 4567',
      'lastPurchase': 256.00,
      'lastVisit': 'Nov 5, 2025',
      'points': 320,
      'isVIP': true,
      'type': 'Regular',
    },
    {
      'name': 'Ann Smith',
      'mobile': '+971 50 765 4321',
      'lastPurchase': 128.00,
      'lastVisit': 'Oct 20, 2025',
      'points': 0,
      'isVIP': false,
      'type': 'New',
    },
    {
      'name': 'Emma Johnson',
      'mobile': '+971 50 246 8102',
      'lastPurchase': 512.00,
      'lastVisit': 'Nov 1, 2025',
      'points': 120,
      'isVIP': true,
      'type': 'VIP',
    },
    {
      'name': 'Michael Brown',
      'mobile': '+971 50 246',
      'lastPurchase': 64.00,
      'lastVisit': 'Sep 15, 2025',
      'points': 0,
      'isVIP': false,
      'type': 'Regular',
    },
  ];

  List<Map<String, dynamic>> filteredCustomers = [];

  @override
  void initState() {
    super.initState();
    filteredCustomers = customers;
  }

  void searchCustomers() {
    setState(() {
      final searchTerm = searchController.text.toLowerCase();
      filteredCustomers = customers.where((customer) {
        final matchesSearch = customer['name'].toString().toLowerCase().contains(searchTerm) ||
            customer['mobile'].toString().toLowerCase().contains(searchTerm);
        
        final matchesFilter = selectedFilter == 'All' || customer['type'] == selectedFilter;
        
        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  void filterCustomers(String filter) {
    setState(() {
      selectedFilter = filter;
      searchCustomers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text(
            "Search Customer",
            style: TextStyle(
              fontFamily: 'poppins',
              color: Colors.white,
              fontSize: 20.sp,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          elevation: 0,
        ),
        body: Column(
          children: [
            // Search Bar with ANA button
            Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 29.h,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: TextField(
                        controller: searchController,
                        onChanged: (_) => searchCustomers(),
                        decoration: InputDecoration(
                          hintText: 'Search by Name, Phone, or Email',
                          hintStyle: TextStyle(
                            fontFamily: 'poppins',
                            fontSize: 10.sp,
                            color: Colors.grey.shade500,
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(left: 8.w, right: 0.w),
                            child: Icon(Icons.search, color: Colors.grey.shade500, size: 18.sp),
                          ),
                          prefixIconConstraints: BoxConstraints(
                            minWidth: 32.w,
                            minHeight: 18.h,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 0.w,
                            vertical: 5.h,
                          ),
                          isDense: true,
                        ),
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // Analytics action
                        },
                        borderRadius: BorderRadius.circular(8.r),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.h),
                          child: Row(
                            children: [
                              Icon(Icons.search, color: Colors.white, size: 14.sp),
                              SizedBox(width: 0.w),
                              Text(
                                'Search',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'poppins',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Filter Tabs
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 0.h),
              child: Row(
                children: [
                  _buildFilterButton('All'),
                  SizedBox(width: 10.w),
                  _buildFilterButton('Credit'),
                  SizedBox(width: 10.w),
                  _buildFilterButton('Special'),
                ],
              ),
            ),
            SizedBox(height: 10.h,),
            // Customer List
            Expanded(
              child: filteredCustomers.isEmpty
                  ? Center(
                      child: Text(
                        'No Customers Found',
                        style: TextStyle(
                          fontFamily: 'poppins',
                          fontSize: 16.sp,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      itemCount: filteredCustomers.length,
                      itemBuilder: (context, index) {
                        final customer = filteredCustomers[index];
                        return _buildCustomerCard(customer);
                      },
                    ),
            ),

            // Add New Customer Button
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15.w),
              child: ElevatedButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddCustomerScreen()),
                  );

                  if (result != null) {
                    setState(() {
                      customers.add(result);
                      searchCustomers();
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Add New Customer',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String label) {
    final isSelected = selectedFilter == label;
    return Expanded(
      child: ElevatedButton(
        onPressed: () => filterCustomers(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Colors.green : Colors.white,
          foregroundColor: isSelected ? Colors.white : Colors.grey.shade700,
          padding: EdgeInsets.symmetric(vertical: 0.h, horizontal: 8.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          elevation: 0,
          minimumSize: Size(0, 28.h),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'poppins',
            fontSize: 14.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerCard(Map<String, dynamic> customer) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: Offset(0, 2),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Icon
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_outline,
                size: 24.sp,
                color: Colors.grey.shade400,
              ),
            ),
            SizedBox(width: 10.w),
            
            // Customer Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer['name'] ?? 'No Name',
                    style: TextStyle(
                      fontFamily: 'poppins',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    customer['mobile'] ?? 'No Mobile',
                    style: TextStyle(
                      fontFamily: 'poppins',
                      fontSize: 12.sp,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Text(
                        'Last Purchase ',
                        style: TextStyle(
                          fontFamily: 'poppins',
                          fontSize: 11.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      if (customer['lastPurchase'] != null) ...[
                        Text(
                          customer['lastPurchase'] is num 
                            ? customer['lastPurchase'].toStringAsFixed(2)
                            : customer['lastPurchase'].toString().replaceAll(RegExp(r'[^0-9.]'), ''),
                          style: TextStyle(
                            fontFamily: 'poppins',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ] else
                        Text(
                          'N/A',
                          style: TextStyle(
                            fontFamily: 'poppins',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                    ],
                  ),
                  Transform.translate(
                    offset: Offset(0, -2.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                'Last Visit ',
                              style: TextStyle(
                                fontFamily: 'poppins',
                                fontSize: 11.sp,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              customer['lastVisit'] ?? 'N/A',
                              style: TextStyle(
                                fontFamily: 'poppins',
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Select Button positioned at bottom right
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, customer);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          elevation: 0,
                          minimumSize: Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Select',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'poppins',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
