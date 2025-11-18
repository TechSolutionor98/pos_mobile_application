import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/customs/ProductDetailDialog.dart';
import 'package:tech_solutionor_pos/customs/dialogue/showDiscountDialog.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/ExpandableFab.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/PaymentMethodScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoice/InvoiceHomeScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoiceScreen.dart';

class CartScreen extends StatefulWidget {
  final String? customerName;
  
  const CartScreen({Key? key, this.customerName}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String? _customerName;

  @override
  void initState() {
    super.initState();
    _loadCustomerName();
  }

  Future<void> _loadCustomerName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _customerName = widget.customerName ?? prefs.getString('selected_customer_name') ?? 'Walk-in Customer';
    });
    
    // If a customer name was passed via constructor, save it to SharedPreferences
    if (widget.customerName != null) {
      await prefs.setString('selected_customer_name', widget.customerName!);
    }
  }

  @override
  Widget build(BuildContext context) {

    final isTablet = MediaQuery.of(context).size.width > 600;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Consumer<CartProvider>(
            builder: (context, cart, _) {
              if (cart.items.isEmpty) {
                return Text(
                  cart.currentInvoiceNumber,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "poppins",
                    fontSize: isTablet ? 16 : 14.sp,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Invoice Information'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Invoice Number: ${cart.currentInvoiceNumber}'),
                          SizedBox(height: 8),
                          Text('Date: ${DateFormat('dd MMM yyyy').format(DateTime.now())}'),
                          SizedBox(height: 8),
                          Text('Time: ${DateFormat('hh:mm a').format(DateTime.now())}'),
                          SizedBox(height: 8),
                          Text('Total Items: ${cart.totalItems}'),
                          SizedBox(height: 8),
                          Text('Total Amount: ${cart.totalPrice.toStringAsFixed(2)}'),
                        ],
                      ),
                      actions: [
                        TextButton(
                          child: Text('Close'),
                          onPressed: () => Navigator.pop(context),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: Text('Clear Cart'),
                          onPressed: () async {
                            await cart.removeHeldCartByInvoice(cart.currentInvoiceNumber);
                            await cart.clearCart();
                            await cart.clearSavedCart();
                            
                            // Clear customer from SharedPreferences
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('selected_customer_name');
                            
                            Navigator.pop(context); // Close invoice info dialog
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => Invoicehomescreen(branch: "", counter: "", balance: "")),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          cart.currentInvoiceNumber,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "poppins",
                            fontSize: isTablet ? 15 : 13.sp,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                        Text(
                          DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now()),
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "poppins",
                            fontSize: isTablet ? 11 : 9.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_drop_down, color: Colors.white, size: 20),
                  ],
                ),
              );
            },
          ),
          leading: Consumer<CartProvider>(
            builder: (context, cart, _) {
              return Padding(
                padding: EdgeInsets.only(left: 4.w),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Invoicehomescreen(
                      branch: "", 
                      counter: "", 
                      balance: "",
                      preSelectedCustomer: _customerName,
                    )));
                  },
                  icon: Icon(Icons.arrow_back, size: 16, color: Colors.white),
                  label: Text("Add More", style: TextStyle(fontSize: isTablet ? 14 : 12.sp, color: Colors.white, fontFamily: "poppins")),
                ),
              );
            },
          ),
          leadingWidth: 115.w,
          foregroundColor: Colors.white,
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.green,
          actions: [
            Consumer<CartProvider>(
              builder: (context, cart, _) {
                if (cart.items.isEmpty) {
                  return SizedBox(width: 115.w);
                }
                return Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                      elevation: 0,
                    ),
                    onPressed: () async {
                      // Save cart with customer name BEFORE clearing SharedPreferences
                      await cart.saveCartAsHold();
                      await cart.clearCart();
                      
                      // Clear customer from SharedPreferences AFTER saving to held cart
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.remove('selected_customer_name');
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Cart held successfully')),
                      );
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Invoicehomescreen(branch: "", counter: "", balance: "")));
                    },
                    icon: Icon(Icons.pan_tool, size: 16, color: Colors.black),
                    label: Text("Hold", style: TextStyle(fontSize: isTablet ? 14 : 12.sp, color: Colors.black, fontFamily: "poppins")),
                  ),
                );
              },
            ),
          ],

        ),
        body: Consumer<CartProvider>(
          builder: (context, cart, _) {
            if (cart.items.isEmpty) {
              return Center(

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(isTablet ? 16.w : 8.w), // larger padding on tablet
                      child: Image.asset(
                        'assets/images/emptycart.jpg',
                        height: isTablet ? 250.h : 150.h, // adaptive height
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: isTablet ? 30.h : 20.h),
                    Text(
                      "Your cart is empty!",
                      style: TextStyle(
                        fontSize: isTablet ? 22.sp : 18.sp, // adaptive font size
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                        fontFamily: "poppins",
                      ),
                    ),
                  ],
                ),

              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  // Items quantity display
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Row(
                      children: [
                        Text(
                          "Items: ${cart.totalItems}",
                          style: TextStyle(
                            fontSize: isTablet ? 16 : 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: "poppins",
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Cart List
                  Container(
                    height: isTablet ? MediaQuery.of(context).size.height * 0.68 : MediaQuery.of(context).size.height * 0.58,
                    child: ListView.builder(
                      itemCount: cart.items.length,
                      itemBuilder: (_, index) {
                        final item = cart.items[index];
                        return GestureDetector(
                          onTap: () async {
                            final updated = await showDialog<bool>(
                              context: context,
                              builder: (_) => ProductDetailDialog(
                                name: item.name,
                                image: item.image,
                                initialPrice: item.price,
                                initialQty: item.quantity,
                                initialDiscount: item.discount,
                                isPercentage: item.isPercentage,
                                itemIndex: index,
                              ),
                            );
                            if (updated == true) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Item updated')),
                              );
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border(
                                bottom: BorderSide(color: Colors.grey.shade200, width: 1),
                              ),
                            ),
                            child: Row(
                              children: [
                                // Product Image
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Image.asset(
                                    item.image,
                                    width: isTablet ? 60 : 50.w,
                                    height: isTablet ? 60 : 50.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                
                                SizedBox(width: 12.w),
                                
                                // Product Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: TextStyle(
                                          fontSize: isTablet ? 16 : 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: "poppins",
                                          color: Colors.black87,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4.h),
                                      // Text(
                                      //   "${item.price.toStringAsFixed(2)} x ${item.quantity} pc",
                                      //   style: TextStyle(
                                      //     fontSize: isTablet ? 14 : 12.sp,
                                      //     color: Colors.grey.shade600,
                                      //     fontFamily: "poppins",
                                      //   ),
                                      // ),
                                      if (item.discount > 0)
                                        Container(
                                          margin: EdgeInsets.only(top: 4.h),
                                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                          decoration: BoxDecoration(
                                            color: Colors.green.shade50,
                                            borderRadius: BorderRadius.circular(4.r),
                                          ),
                                          child: Text(
                                            "-${item.discount}${item.isPercentage ? '%' : ''}",
                                            style: TextStyle(
                                              fontSize: isTablet ? 12 : 10.sp,
                                              color: Colors.green.shade700,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                
                                SizedBox(width: 8.w),
                                
                                // Price
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${item.total.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        fontSize: isTablet ? 16 : 14.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                        fontFamily: "poppins",
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      "${item.price.toStringAsFixed(2)} x ${item.quantity} pc",
                                      style: TextStyle(
                                        fontSize: isTablet ? 12 : 10.sp,
                                        color: Colors.grey.shade600,
                                        fontFamily: "poppins",
                                      ),
                                    ),
                                  ],
                                ),
                                
                                SizedBox(width: 8.w),
                                
                                // Arrow Icon
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.grey.shade600,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        floatingActionButton: Consumer<CartProvider>(
          builder: (context, cart, _) {
            if (cart.items.isEmpty) return SizedBox.shrink();
            return Padding(
              padding:  EdgeInsets.only(bottom: 0.w, right: 7.w,left: 7.w),
              child: ExpandableFab(
                onDiscount: () => Dialogs.showDiscountDialog(context, cart),
                onFee: () => Dialogs.showFeeDialog(context, cart),
              ), // Ensure ExpandableFab aligns children correctly too
            );
          },
        ),
      
      
        bottomNavigationBar: Consumer<CartProvider>(
          builder: (context, cart, _) {
            if (cart.items.isEmpty) return SizedBox.shrink();
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.1),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PaymentMethodScreen(totalAmount: cart.totalPrice),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left half: Quantity and Items
                          Row(
                            children: [
                              Icon(Icons.payment, color: Colors.white, size: isTablet ? 20 : 18.w),
                              SizedBox(width: 8.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Items: ${cart.totalItems}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFamily: "poppins",
                                          fontSize: isTablet ? 14 : 13.sp,
                                        ),
                                      ),
                                      Text(
                                        " | ",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFamily: "poppins",
                                          fontSize: isTablet ? 14 : 13.sp,
                                        ),
                                      ),
                                      Text(
                                        "Qty: ${cart.items.fold(0, (sum, item) => sum + item.quantity)}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFamily: "poppins",
                                          fontSize: isTablet ? 14 : 13.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    _customerName ?? "Walk-in Customer",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "poppins",
                                      fontSize: isTablet ? 11 : 10.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Right half: PAY-Total
                          Text(
                            "PAY - ${cart.totalPrice.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: "poppins",
                              fontSize: isTablet ? 14 : 15.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
