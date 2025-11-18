import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Models/CartItem.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/CartScreen.dart';

class HoldCartItemsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: true);
    final heldCarts = cart.heldCarts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Hold Invoices", style: TextStyle()),
        centerTitle: true,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0,
      ),
      body: heldCarts.isEmpty
          ? Center(child: Text('No held carts'))
          : ListView.builder(
        itemCount: heldCarts.length,
        itemBuilder: (context, index) {
          final holdCart = heldCarts[index];
          final invoice = holdCart['invoice'] ?? 'Unknown';
          final items = holdCart['items'] as List<CartItem>;

          return Card(
            margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(10.w),
              title: Text(
                'Invoice $invoice - ${items.length} items',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('${items.fold<int>(0, (sum, item) => sum + item.quantity)} items'),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red.shade400),
                onPressed: () async {
                  // Confirm deletion
                  final shouldDelete = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Delete Cart'),
                      content: Text('Are you sure you want to permanently delete this held cart?'),
                      actions: [
                        TextButton(
                          child: Text('No'),
                          onPressed: () => Navigator.pop(context, false),
                        ),
                        TextButton(
                          child: Text('Yes'),
                          onPressed: () => Navigator.pop(context, true),
                        ),
                      ],
                    ),
                  );

                  if (shouldDelete == true) {
                    // Delete the held cart
                    await cart.removeHeldCart(index);
                  }
                },
              ),
              onTap: () async {
                cart.clearCart();
                cart.addItemsFromHold(items, invoice); // Set invoice number from held cart
                
                // Restore customer name if it was saved with the held cart
                final customerName = holdCart['customerName'] as String?;
                if (customerName != null) {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('selected_customer_name', customerName);
                }
                
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen(customerName: customerName)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
