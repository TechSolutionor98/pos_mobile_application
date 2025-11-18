import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/AddProduct/AddProductScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindCustomer/FindCustomerScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindInvoice/FindInvoicesScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoice/InvoiceHomeScreen.dart';

class PosHomeScreen extends StatelessWidget {
  final String branch;
  final String counter;
  final String balance;
  const PosHomeScreen({super.key, required this.branch, required this.counter, required this.balance});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    final isTablet = MediaQuery.of(context).size.width > 600;


    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text("Dashboard", style: TextStyle()),
          centerTitle: true,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white, ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          elevation: 0,
        ),
        body: Column(
          children: [
            SizedBox(height: 8,),
            // IntrinsicHeight(
            //   child: Container(
            //     margin: EdgeInsets.all(isTablet ? 24.w : 16.w),
            //     padding: EdgeInsets.symmetric(
            //       horizontal: isTablet ? 24.w : 16.w,
            //       vertical: isTablet ? 20.h : 16.h,
            //     ),
            //     decoration: BoxDecoration(
            //       color: Colors.grey.shade100,
            //       borderRadius: BorderRadius.circular(16.r),
            //     ),
            //     child: Row(
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       children: [
            //         // Text Column
            //         Expanded(
            //           flex: 2,
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               Text(
            //                 "POINT",
            //                 style: TextStyle(
            //                   fontSize: isTablet ? 42 : 24.sp,
            //                   fontWeight: FontWeight.bold,
            //                   fontFamily: "poppins",
            //                 ),
            //               ),
            //               Text(
            //                 "OF SALE",
            //                 style: TextStyle(
            //                   fontSize: isTablet ? 42 : 24.sp,
            //                   fontWeight: FontWeight.bold,
            //                   fontFamily: "poppins",
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //         // Image Column
            //         Expanded(
            //           flex: 1,
            //           child: Container(
            //             padding: EdgeInsets.only(left: isTablet ? 12.w : 8.w),
            //             child: Image.asset(
            //               "assets/images/posmachine.png",
            //               height: isTablet ? 140.h : 100.h,
            //               width: isTablet ? 140.h : 100.h,
            //               fit: BoxFit.contain,
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isTablet ? 16.w : 8.w),
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: isTablet ? 1.5 : 0.95,
                  crossAxisSpacing: isTablet ? 16.w : 12.w,
                  mainAxisSpacing: isTablet ? 16.h : 12.h,
                  children: [
                    // New Invoice Button
                    GestureDetector(
                      onTap: () async {
                        final cartProvider = Provider.of<CartProvider>(context, listen: false);

                        await cartProvider.clearCart(); // make sure this is Future<void> in CartProvider
                        cartProvider.generateNewInvoiceNumber();

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Invoicehomescreen(
                              branch: branch,
                              counter: counter,
                              balance: balance,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTablet ? 24.w : 16.w,
                          vertical: isTablet ? 20.h : 16.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Icon
                              Icon(
                                Icons.receipt_long,
                                size: isTablet ? 70.h : 55.h,
                                color: Colors.white,
                              ),
                              SizedBox(height: 12.h),
                              // Text
                              Text(
                                "NEW",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                              Text(
                                "INVOICE",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Find Customer Button
                    GestureDetector(
                      onTap: () async {
                        final result = await Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => FindCustomerScreen())
                        );
                        
                        if (result != null) {
                          // Save customer to SharedPreferences
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString('selected_customer_name', result['name']);
                          
                          // Navigate to InvoiceHomeScreen with customer
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Invoicehomescreen(
                                branch: "",
                                counter: "",
                                balance: "",
                                preSelectedCustomer: result['name'],
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTablet ? 24.w : 16.w,
                          vertical: isTablet ? 20.h : 16.h,
                        ),
                        decoration: BoxDecoration(
                            color: Colors.green,
                          borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Icon
                              Icon(
                                Icons.search,
                                size: isTablet ? 70.h : 55.h,
                                color: Colors.white,
                              ),
                              SizedBox(height: 12.h),
                              // Text
                              Text(
                                "FIND",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                              Text(
                                "CUSTOMER",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

// Find Invoice Button
                    GestureDetector(
                      onTap: () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => FindInvoiceScreen()),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTablet ? 24.w : 16.w,
                            vertical: isTablet ? 20.h : 16.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Icon
                              Icon(
                                Icons.description_outlined,
                                size: isTablet ? 70.h : 55.h,
                                color: Colors.white,
                              ),
                              SizedBox(height: 12.h),
                              // Text
                              Text(
                                "FIND",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                              Text(
                                "INVOICE",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

// Add Product Button
                    GestureDetector(
                      onTap: () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddProductScreen()),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTablet ? 24.w : 16.w,
                          vertical: isTablet ? 20.h : 16.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Icon
                              Icon(
                                Icons.add_shopping_cart,
                                size: isTablet ? 70.h : 55.h,
                                color: Colors.white,
                              ),
                              SizedBox(height: 12.h),
                              // Text
                              Text(
                                "ADD",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                              Text(
                                "PRODUCT",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 26.sp : 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "poppins",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
