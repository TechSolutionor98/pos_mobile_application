import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';

class ViewInvoiceScreen extends StatelessWidget {
  final double cash;
  final double card;
  final double other;

  const ViewInvoiceScreen({
    super.key,
    required this.cash,
    required this.card,
    required this.other,
  });

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    final subtotal = cart.items.fold(0.0, (sum, item) => sum + item.total);
    final discountValue = cart.discount;
    final isPercentage = cart.isPercentageDiscount;
    final discountAmount = isPercentage ? subtotal * (discountValue / 100) : discountValue;
    final fee = cart.fee;

    final total = subtotal  - discountAmount + fee;

    final paid = cash + card + other;
    final returnAmount = paid - total;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          title: const Text("Invoice"),
          centerTitle: true,
          foregroundColor: Colors.white,
          backgroundColor: Colors.green,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isMobile ? double.infinity : 500,
              ),
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo & Header
                      CircleAvatar(
                        backgroundImage: AssetImage("assets/logo.png"),
                        radius: isMobile ? 25 : 30,
                      ),
                      const SizedBox(height: 10),
                      Text("TRN: 123456789", style: TextStyle(fontWeight: FontWeight.bold, fontSize: isMobile ? 14 : 16)),
                      Text("Invoice No: ${cart.currentInvoiceNumber}", style: TextStyle(fontSize: isMobile ? 13 : 15)),
                      Text("BRANCH: Main Branch (0001)", style: TextStyle(fontSize: isMobile ? 13 : 15)),
                      const SizedBox(height: 6),
                      Text("Date: ${DateTime.now().toString().split('.').first}", style: TextStyle(fontSize: isMobile ? 12 : 14)),
                      const Text("User: admin"),
                      const SizedBox(height: 12),
      
                      Divider(thickness: 1.2),
      
                      // Table Header
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: const [
                            SizedBox(width: 25, child: Text("SL", style: TextStyle(fontWeight: FontWeight.bold))),
                            Expanded(child: Text("Item", style: TextStyle(fontWeight: FontWeight.bold))),
                            SizedBox(width: 40, child: Text("Qty", style: TextStyle(fontWeight: FontWeight.bold))),
                            SizedBox(width: 70, child: Text("Total", style: TextStyle(fontWeight: FontWeight.bold))),
                          ],
                        ),
                      ),
      
                      // Item Rows
                      ...List.generate(cart.items.length, (index) {
                        final item = cart.items[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            children: [
                              SizedBox(width: 25, child: Text("${index + 1}")),
                              Expanded(child: Text(item.name, overflow: TextOverflow.ellipsis)),
                              SizedBox(width: 40, child: Text("${item.quantity}")),
                              SizedBox(width: 70, child: Text("OMR ${item.total.toStringAsFixed(2)}")),
                            ],
                          ),
                        );
                      }),
      
                      Divider(thickness: 1.2),
      
                      // Payment Method Breakdown
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Payment Method", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Cash: OMR ${cash.toStringAsFixed(2)}"),
                            Text("Card: OMR ${card.toStringAsFixed(2)}"),
                            Text("Other: OMR ${other.toStringAsFixed(2)}"),
                          ],
                        ),
                      ),
      
                      const SizedBox(height: 10),
                      Divider(thickness: 1.2),
      
                      // Summary
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Sub Total: OMR ${subtotal.toStringAsFixed(2)}"),
                            Text("Discount: OMR ${discountAmount.toStringAsFixed(2)}"
                                "${isPercentage ? " (${discountValue.toStringAsFixed(2)}%)" : ""}"),
                            Text("Fee: OMR ${fee.toStringAsFixed(2)}"),
                            Text("Total: OMR ${total.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text("Return: OMR ${returnAmount < 0 ? "0.00" : returnAmount.toStringAsFixed(2)}"),
                          ],
                        ),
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
