import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';

class BackOfficeScreen extends StatelessWidget {
  const BackOfficeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;


    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: FColors.grab,
          title: Text("Back Office", style: TextStyle(fontSize: 18)),
          centerTitle: true,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          elevation: 0,
        ),
        body: Column(
          children: [
            IntrinsicHeight(
              child: Container(
                margin: EdgeInsets.all(isTablet ? 24.w : 16.w),
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 24.w : 16.w,
                  vertical: isTablet ? 20.h : 16.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Text Column
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "BACK",
                            style: TextStyle(
                              fontSize: isTablet ? 42 : 24.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: "poppins",
                            ),
                          ),
                          Text(
                            "OFFICE",
                            style: TextStyle(
                              fontSize: isTablet ? 42 : 24.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: "poppins",
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Image Column
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: EdgeInsets.only(left: isTablet ? 12.w : 8.w),
                        child: Image.asset(
                          "assets/images/office.png",
                          height: isTablet ? 140.h : 100.h,
                          width: isTablet ? 140.h : 100.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomButton(
                      text: "Sales Report",
                      icon: Icons.receipt_long,
                      onPressedAsync: () async {},
                      height: 50.h,
                      width: isTablet ? 450 : 320.w,
                    ),
                    CustomButton(
                      text: "Invoice Report",
                      icon: Icons.request_page_sharp,
                      onPressedAsync: () async {},
                      height: 50.h,
                      width: isTablet ? 450 : 320.w,
                    ),
                    CustomButton(
                      text: "Order Report",
                      icon: Icons.description_outlined,
                      onPressedAsync: () async {},
                      height: 50.h,
                      width: isTablet ? 450 : 320.w,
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
