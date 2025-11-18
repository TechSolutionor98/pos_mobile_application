import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String image;
  final double price;
  final VoidCallback onAdd;
  final VoidCallback onLongPress;

  const ProductCard({
    required this.name,
    required this.image,
    required this.price,
    required this.onAdd,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return GestureDetector(
      onTap: onAdd,
      onLongPress: onLongPress,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4.r)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            // Price Text
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  price.toStringAsFixed(2),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    fontSize: isTablet ? 15 : 14.sp,
                    fontFamily: "poppins",
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),

            // Product Image → flexible to avoid overflow
            Flexible(
              flex: 5,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                alignment: Alignment.center,
                child: Image.asset(
                  image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 4.h),

            // Product Name
            Flexible(
              flex: 2,
              child: Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: isTablet ? 14 : 13.sp,
                  fontFamily: "poppins",
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
