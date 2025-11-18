import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressedAsync,
    this.bcolor,
    this.fcolor,
    this.bordercolor,
    this.assetIconPath,
    this.fontsize,
    this.height,
    this.width,
    this.loadingIndicator,
    this.icon,
    this.gradient,
    this.radius,
    this.padding,
    this.txtsize,
  });

  final String text;
  final Future<void> Function() onPressedAsync;
  final Color? bcolor;
  final Color? fcolor;
  final Color? bordercolor;
  final double? fontsize;
  final double? height;
  final double? width;
  final double? txtsize;
  final double? radius;
  final String? assetIconPath;
  final Widget? loadingIndicator;
  final IconData? icon;
  final LinearGradient? gradient;
  final EdgeInsetsGeometry? padding;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool isLoading = false;

  Future<void> _handlePress() async {
    setState(() => isLoading = true);
    try {
      await widget.onPressedAsync();
    } catch (e) {
      debugPrint('Button error: $e');
    }
    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double borderRadius = (widget.radius ?? 20).r;

    // Dynamically calculate height
    final isTablet = MediaQuery.of(context).size.width > 600;

    final double buttonHeight = widget.height ??
        (isTablet ? 50.0 : 50.h); // keep button consistent height



    return Padding(
      padding: (widget.padding ?? EdgeInsets.only(bottom: 10)),
      child: SizedBox(
        width: (widget.width ?? 0.8.sw),
        height: buttonHeight,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: widget.gradient == null ? widget.bcolor ?? Colors.green : null,
            gradient: widget.gradient,
          ),
          child: ElevatedButton(
            onPressed: isLoading ? null : _handlePress,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              elevation: 10,
              side: BorderSide(
                color: widget.bordercolor ?? Colors.green,
                width: 1.w,
              ),
              foregroundColor: widget.fcolor ?? Colors.white,
              textStyle: TextStyle(
                fontSize: (widget.fontsize ?? 18).sp,
                fontFamily: 'poppins',
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            child: isLoading
                ? widget.loadingIndicator ??
                SizedBox(
                  height: 24.h,
                  width: 24.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.w,
                    color: Colors.white,
                  ),
                )
                : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.assetIconPath != null) ...[
                  Image.asset(widget.assetIconPath!, height: 24.h, width: 24.w),
                  SizedBox(width: 8.w),
                ],
                if (widget.icon != null) ...[
                  Icon(
                    widget.icon,
                    size: isTablet ? 20.0 : 15.w, // 20 px is a nice size for tablet
                    color: widget.fcolor ?? Colors.white,
                  ),
                  SizedBox(width: 3),
                ],
                Flexible(
                  child: Text(
                    widget.text,
                    style: TextStyle(
                      fontSize: isTablet ? (widget.txtsize ?? 15) : (widget.txtsize ?? 15).sp,),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
