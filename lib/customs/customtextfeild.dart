import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.labelText,
    this.hintText = '',
    this.hideText = false,
    this.borderRadius = 20.0,
    this.focusBorderRadius,
    this.controller,
    this.validator,
    this.keyboardType,
    this.onChanged,
    this.inputFormatters,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly = false,
    this.height,
    this.width,
    this.backgroundColor = Colors.white,
    this.hintColor = Colors.grey,
    this.textColor = Colors.black,
    this.borderColor = Colors.black,
    this.focusedBorderColor = Colors.brown,
    this.textalign,
    this.fontsize,
    this.onTap,
    this.scrollController,
  });

  final String? labelText;
  final String hintText;
  final bool readOnly;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool hideText;
  final double borderRadius;
  final double? fontsize;
  final double? focusBorderRadius;
  final double? height;
  final double? width;
  final Color backgroundColor;
  final Color hintColor;
  final Color textColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final TextInputType? keyboardType;
  final TextAlign? textalign;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (width ?? 0.85.sw),
      height: (height ?? 55.h),
      child: TextFormField(
        textAlign: textalign ?? TextAlign.start,
        controller: controller,
        obscureText: hideText,
        validator: validator,
        onChanged: onChanged,
        readOnly: readOnly,
        onTap: onTap,
        scrollPhysics: const BouncingScrollPhysics(),
        scrollController: scrollController,
        maxLines: 1,
        scrollPadding: EdgeInsets.all(10.w),
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        style: TextStyle(
          height: 1,
          fontSize: MediaQuery.of(context).size.width > 600
              ? fontsize ?? 15
              : (fontsize ?? 15).sp,

          color: textColor,
          fontFamily: 'poppins',
          overflow: TextOverflow.visible,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: backgroundColor,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular((focusBorderRadius ?? borderRadius).r),
            borderSide: BorderSide(
              color: focusedBorderColor,
              width: 2.w,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 2.w,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 2.w,
            ),
          ),
          labelText: labelText,
          labelStyle: TextStyle(
            fontSize: MediaQuery.of(context).size.width > 600
                ? fontsize ?? 15
                : (fontsize ?? 15).sp,
            color: textColor,
            fontFamily: 'poppins',
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: MediaQuery.of(context).size.width > 600
                ? fontsize ?? 15
                : (fontsize ?? 15).sp,
            color: hintColor,
            fontFamily: 'poppins',
          ),
        ),
      ),
    );
  }
}
