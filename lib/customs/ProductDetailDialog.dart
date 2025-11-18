import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:tech_solutionor_pos/Models/CartItem.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/colors/colors.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/customs/customtextfeild.dart';

class ProductDetailDialog extends StatefulWidget {
  final String name;
  final String image;
  final double initialPrice;
  final int initialQty;
  final double initialDiscount;
  final bool isPercentage;
  final int itemIndex;

  const ProductDetailDialog({
    Key? key,
    required this.name,
    required this.image,
    required this.initialPrice,
    required this.initialQty,
    required this.initialDiscount,
    required this.isPercentage,
    required this.itemIndex,
  }) : super(key: key);

  @override
  State<ProductDetailDialog> createState() => _ProductDetailDialogState();
}

class _ProductDetailDialogState extends State<ProductDetailDialog> {
  late TextEditingController priceController;
  late TextEditingController qtyController;
  late TextEditingController discountController;

  bool isPercentage = false;

  @override
  void initState() {
    super.initState();
    priceController = TextEditingController(text: widget.initialPrice.toStringAsFixed(2));
    qtyController = TextEditingController(text: '1');
    discountController = TextEditingController(text: '0');
    isPercentage = widget.isPercentage;
  }

  @override
  void dispose() {
    priceController.dispose();
    qtyController.dispose();
    discountController.dispose();
    super.dispose();
  }

  double get total {
    final price = double.tryParse(priceController.text) ?? 0;
    final qty = int.tryParse(qtyController.text) ?? 1;
    final discount = double.tryParse(discountController.text) ?? 0;

    double gross = price * qty;
    double discountAmount = isPercentage ? (gross * discount / 100) : discount;
    double net = gross - discountAmount;

    return net < 0 ? 0 : net;
  }

  void adjustPrice(bool increase) {
    double current = double.tryParse(priceController.text) ?? widget.initialPrice;
    setState(() {
      current += increase ? 1 : -1;
      if (current < 0) current = 0;
      priceController.text = current.toStringAsFixed(2);
    });
  }

  void adjustQty(bool increase) {
    int current = int.tryParse(qtyController.text) ?? 1;
    setState(() {
      current += increase ? 1 : -1;
      if (current < 1) current = 1;
      qtyController.text = current.toString();
    });
  }

  @override
  Widget build(BuildContext context) {

    final isTablet = MediaQuery.of(context).size.width > 600;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 400.w,
        ),
        child: AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Product Image + Name
                Row(
                  children: [
                    Image.asset(widget.image, height: isTablet ? 70 : 50.h, width: isTablet ? 70 : 50.w),

                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(widget.name,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: isTablet?18:16, fontFamily: "poppins")),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),

                // PRICE
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("Price", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "poppins")),
                    SizedBox(height: 5.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Minus Button (Left)
                        Container(
                          height: isTablet ? 50 : 40.h,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(6.r),
                              bottomLeft: Radius.circular(6.r),

                            ),
                            border: Border.fromBorderSide(BorderSide(color: Colors.green)),
                          ),
                          child: IconButton(
                            onPressed: () => adjustPrice(false),
                            icon: Icon(Icons.remove, color: Colors.white),
                            iconSize: isTablet ? 28 : 20.sp,
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(minWidth: 40.w),
                          ),
                        ),

                        // TextField (Center)
                        SizedBox(
                          width: isTablet ? 150 : 130.w,
                          height: isTablet ? 50 : 40.h,
                          child: CustomTextField(
                            controller: priceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            borderRadius: 0,
                            borderColor: FColors.grab,
                          ),
                        ),

                        // Plus Button (Right)
                        Container(
                          height: isTablet ? 50 : 40.h,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(6.r),
                              bottomRight: Radius.circular(6.r),
                            ),
                            border: Border.fromBorderSide(BorderSide(color: Colors.green)),
                          ),
                          child: IconButton(
                            onPressed: () => adjustPrice(true),
                            icon: const Icon(Icons.add, color: Colors.white),
                            iconSize: isTablet ? 28 : 20.sp,
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(minWidth: 40.w),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("Quantity", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "poppins")),
                    SizedBox(height: 5.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Minus Button (Left)
                        Container(
                          height: isTablet ? 50 : 40.h,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(6.r),
                              bottomLeft: Radius.circular(6.r),
                            ),
                            border: Border.fromBorderSide(BorderSide(color: Colors.green)),
                          ),
                          child: IconButton(
                            onPressed: () => adjustQty(false),
                            icon: Icon(Icons.remove, color: Colors.white),
                            iconSize: isTablet ? 28 : 20.sp,
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(minWidth: 40.w),
                          ),
                        ),

                        // Quantity TextField (Center)
                        SizedBox(
                          width: isTablet ? 150 : 130.w,
                          height: isTablet ? 50 : 40.h,
                          child:CustomTextField(
                            controller: qtyController,
                            keyboardType: TextInputType.number,
                            onChanged: (_)=> setState(() {}),
                            borderRadius: 0,
                            borderColor: FColors.grab,
                          ),
                        ),

                        // Plus Button (Right)
                        Container(
                          height: isTablet ? 50 : 40.h,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(6.r),
                              bottomRight: Radius.circular(6.r),
                            ),
                            border: Border.fromBorderSide(BorderSide(color: Colors.green)),
                          ),
                          child: IconButton(
                            onPressed: () => adjustQty(true),
                            icon: Icon(Icons.add, color: Colors.white),
                            iconSize: isTablet ? 28 : 20.sp,
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(minWidth: 40.w),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 15.h),

                // Discount Toggle + Input
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: "Disc %",
                        width: isTablet ? 120.w : 100.w,
                        txtsize: isTablet ? 17 : 15.sp,
                        onPressedAsync: () async {
                          setState(() => isPercentage = true);
                        },
                        bcolor: isPercentage ? Colors.green : Colors.grey[300],
                        fcolor: isPercentage ? Colors.white : Colors.black,
                        bordercolor: isPercentage ? Colors.green : Colors.grey[300],
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Expanded(
                      child: CustomButton(
                        text: "Disc Amt",
                        width: isTablet ? 120.w : 100.w,
                        txtsize: isTablet ? 17 : 15.sp,
                        onPressedAsync: () async {
                          setState(() => isPercentage = false);
                        },
                        bcolor: !isPercentage ? Colors.green : Colors.grey[300],
                        fcolor: !isPercentage ? Colors.white : Colors.black,
                        bordercolor: !isPercentage ? Colors.green : Colors.grey[300],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 5.h),

                // Discount Display (Styled like Total)
                Container(
                  height: isTablet ? 55 : 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  child: Row(
                    children: [
                       Text("Discount:", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "poppins",fontSize: isTablet ? 17 : 15.sp,
                       )),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: discountController,
                          keyboardType: TextInputType.number,
                          maxLines: 1,
                          textAlign: TextAlign.center,
                          style:  TextStyle(fontWeight: FontWeight.bold,fontSize: isTablet ? 17 : 15.sp,),
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: isPercentage ? "% e.g. 10" : "e.g. 5.00",
                            border: InputBorder.none,
                            isCollapsed: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10.h),

                // Total Display
                Container(
                  height: isTablet ? 55 : 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Total OMR:",
                        style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "poppins",fontSize: isTablet ? 17 : 15.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          total.toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style:  TextStyle(fontWeight: FontWeight.bold,fontSize: isTablet ? 17 : 15.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10.h),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("BACK", style: TextStyle(color: Colors.red, fontFamily: "poppins",fontSize: isTablet ? 16 : 14.sp)),
                    ),
                    CustomButton(
                      text: "UPDATE",
                      txtsize: isTablet ? 16 : 14,
                      width: isTablet ? 120.w : 100.w, // optional, you can adjust width
                      onPressedAsync: () async {
                        final cartProvider = Provider.of<CartProvider>(context, listen: false);
                        final qty = int.tryParse(qtyController.text) ?? widget.initialQty;
                        final price = double.tryParse(priceController.text) ?? widget.initialPrice;
                        final discount = double.tryParse(discountController.text) ?? widget.initialDiscount;

                        final updatedItem = CartItem(
                          name: widget.name,
                          image: widget.image,
                          price: price,
                          quantity: qty,
                          discount: discount,
                          isPercentage: isPercentage,
                        );

                        if (widget.itemIndex >= 0) {
                          cartProvider.updateItem(widget.itemIndex, updatedItem);
                        } else {
                          cartProvider.addToCart(updatedItem);
                        }

                        Navigator.pop(context, true);
                      },
                    )

                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
