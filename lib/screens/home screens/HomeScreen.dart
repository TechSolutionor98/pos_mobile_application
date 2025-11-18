import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';
import 'package:tech_solutionor_pos/screens/Auth/LoginScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/BackOffice.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoiceScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isTablet = MediaQuery.of(context).size.width > 600;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Newinvoicescreen()));
                },
                child: Container(
                  color: FColors.grab, // Bright green background
                  child: Stack(
                    children: [
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              flex: 1,
                              child: Image.asset(
                                'assets/images/posmachine.png',
                                fit: BoxFit.contain,
                              ),
                            ),

                            SizedBox(height: 20.h),
                            Text(
                              'POS',
                              style: TextStyle(
                                fontSize: isTablet? 22: 22.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 20.h,
                        right: 20.w,
                       child:  GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => LoginScreen()),
                            );
                          },
                          child: CircleAvatar(
                            radius: 22.r,
                            backgroundColor: Colors.black,
                            child: Icon(
                              Icons.power_settings_new,
                              size: MediaQuery.of(context).size.width > 600 ? 24 : 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),

                      ),

                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BackOfficeScreen()));
                },
                child: Container(
                  color: Colors.black,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/office.png',
                          height: 200.h,
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          'BACK OFFICE',
                          style: TextStyle(
                            fontSize:isTablet? 22: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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
    );
  }
}
