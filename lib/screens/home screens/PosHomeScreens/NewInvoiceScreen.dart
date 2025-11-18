import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/customs/toast.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreen.dart';

class Newinvoicescreen extends StatefulWidget {
  @override
  _NewinvoicescreenState createState() => _NewinvoicescreenState();
}

class _NewinvoicescreenState extends State<Newinvoicescreen> {
  String? selectedOutlet;
  String? selectedCounter;
  TextEditingController cashController = TextEditingController(text: '0');

  final List<String> outletList = ['1', '2', '3'];
  final List<String> counterList = ['A', 'B', 'C'];

  File? _selectedImage;

  Future<void> _pickImage() async {
    final status = await Permission.storage.request();
    if (status.isGranted) {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked != null) {
        setState(() {
          _selectedImage = File(picked.path);
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Permission denied to access gallery")),
      );
    }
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
            title: Text("POS", style: TextStyle(fontSize: isTablet ? 20 : 20.sp)),
            centerTitle: true,
            foregroundColor: Colors.white,
            leading: BackButton(),
            backgroundColor: FColors.grab,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isTablet ? 500 : double.infinity,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.green, width: isTablet? 5:3.w),
                            ),
                            child: CircleAvatar(
                              radius: isTablet ? 70 : 70.r,
                              backgroundImage: _selectedImage != null
                                  ? FileImage(_selectedImage!)
                                  : AssetImage('assets/images/logo.png') as ImageProvider,
                            ),
                          ),
                          Positioned(
                            bottom:isTablet? 5: 10.h,
                            right: isTablet? 5: 10.w,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: SizedBox.shrink(),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Hello, Attala أطّلا',
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 18.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: "poppins",
                        ),
                      ),
                      SizedBox(height: 25.h),

                      // Dropdown 1
                      DropdownButtonFormField<String>(
                        value: selectedOutlet,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                          labelText: 'Select Outlet',
                          labelStyle: TextStyle(
                            fontSize: isTablet ? 15 : 15.sp,
                            fontFamily: 'poppins',
                            color: Colors.grey.shade700,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        items: outletList.map((outlet) {
                          return DropdownMenuItem(
                            value: outlet,
                            child: Text(
                              outlet,
                              style: TextStyle(
                                fontFamily: "poppins",
                                fontSize: isTablet ? 14 : 14.sp,
                                color: Colors.black,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() => selectedOutlet = val);
                        },
                      ),

                      SizedBox(height: 15.h),

                      // Dropdown 2
                      DropdownButtonFormField<String>(
                        value: selectedCounter,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                          labelText: 'Select Counter',
                          labelStyle: TextStyle(
                            fontSize: isTablet ? 15 : 15.sp,
                            fontFamily: 'poppins',
                            color: Colors.grey.shade700,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        items: counterList.map((counter) {
                          return DropdownMenuItem(
                            value: counter,
                            child: Text(
                              counter,
                              style: TextStyle(
                                fontFamily: "poppins",
                                fontSize: isTablet ? 14 : 14.sp,
                                color: Colors.black,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() => selectedCounter = val);
                        },
                      ),

                      SizedBox(height: 15.h),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Enter Cash Drawer Balance",
                          style: TextStyle(
                            fontSize: isTablet ? 15 : 15.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: "poppins",
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),

                      TextField(
                        style: TextStyle(
                          fontSize: isTablet ? 15 : 15.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: "poppins",
                        ),
                        controller: cashController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintStyle: TextStyle(
                            fontSize: isTablet ? 15 : 15.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: "poppins",
                            color: Colors.grey,
                          ),
                          hintText: "0",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      SizedBox(height: 30.h),

                      CustomButton(
                        text: "Open Drawer",
                        onPressedAsync: () async {
                          // Check if the required fields are filled
                          if (selectedOutlet == null || selectedCounter == null
                              // || cashController.text.isEmpty
                              // || double.tryParse(cashController.text) == null ||
                              // double.parse(cashController.text) <= 0)
                             )
                          {
                            // If any of the fields are empty or invalid, show a SnackBar with an error message
                           showToast("All attributes are required!", 15);
                          } else {
                            // If all fields are valid, navigate to the next screen
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PosHomeScreen(
                                  branch: selectedOutlet ?? '',
                                  counter: selectedCounter ?? '',
                                  balance: cashController.text,
                                ),
                              ),
                            );
                          }
                        },
                        radius: 4.r,
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
