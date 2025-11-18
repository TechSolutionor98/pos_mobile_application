import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/InvoiceScreens/ViewInvoiceScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoice/InvoiceHomeScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoiceScreen.dart';

class PaymentInvoiceScreen extends StatelessWidget {
  final double cash;
  final double card;
  final double other;
  const PaymentInvoiceScreen({super.key, required this.cash, required this.card, required this.other});

  Future<void> _saveInvoiceLocally(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final cart = Provider.of<CartProvider>(context, listen: false);

    final subtotal = cart.items.fold(0.0, (sum, item) => sum + item.total);
    final discountValue = cart.discount;
    final isPercentage = cart.isPercentageDiscount;
    final discountAmount = isPercentage ? subtotal * (discountValue / 100) : discountValue;
    final fee = cart.fee;
    final total = subtotal - discountAmount + fee;
    final paid = cash + card + other;
    final returnAmount = paid - total;

    // Print the details to debug
    print("Subtotal: OMR ${subtotal.toStringAsFixed(2)}");
    print("Discount: OMR ${discountAmount.toStringAsFixed(2)}");
    print("Fee: OMR ${fee.toStringAsFixed(2)}");
    print("Total: OMR ${total.toStringAsFixed(2)}");
    print("Paid (Cash + Card + Other): OMR ${paid.toStringAsFixed(2)}");
    print("Cash Amount: OMR ${cash.toStringAsFixed(2)}");
    print("Card Amount: OMR ${card.toStringAsFixed(2)}");
    print("Return Amount: OMR ${returnAmount < 0 ? "0.00" : returnAmount.toStringAsFixed(2)}");

    // Save the invoice details as a string or serialized data
    String invoiceDetails = 'Subtotal: OMR ${subtotal.toStringAsFixed(2)}\n'
        'Discount: OMR ${discountAmount.toStringAsFixed(2)}\n'
        'Fee: OMR ${fee.toStringAsFixed(2)}\n'
        'Total: OMR ${total.toStringAsFixed(2)}\n'
        'Paid (Cash + Card + Other): OMR ${paid.toStringAsFixed(2)}\n'
        'Cash: OMR ${cash.toStringAsFixed(2)}\n'
        'Card: OMR ${card.toStringAsFixed(2)}\n'
        'Return Amount: OMR ${returnAmount < 0 ? "0.00" : returnAmount.toStringAsFixed(2)}';

    print("Invoice Details: $invoiceDetails");

    // Save the invoice details in SharedPreferences
    await prefs.setString('saved_invoice', invoiceDetails);
  }

  Future<void> _printInvoice(BuildContext context) async {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final pdf = pw.Document();

    final subtotal = cart.items.fold(0.0, (sum, item) => sum + item.total);
    final discountValue = cart.discount;
    final isPercentage = cart.isPercentageDiscount;
    final discountAmount = isPercentage ? subtotal * (discountValue / 100) : discountValue;
    final fee = cart.fee;
    final total = subtotal - discountAmount + fee;
    final paid = cash + card + other;
    final returnAmount = paid - total;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text("Invoice", style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 10),
              pw.Text("TRN: 123456789"),
              pw.Text("Invoice No: ${cart.currentInvoiceNumber}"),
              pw.Text("Branch: Main Branch (0001)"),
              pw.Text("Date: ${DateTime.now().toString().split('.').first}"),
              pw.Text("User: admin"),
              pw.SizedBox(height: 10),
              pw.Divider(),

              pw.Text("Items:", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 5),
              pw.Table.fromTextArray(
                headers: ['SL', 'Item', 'Qty', 'Total'],
                data: List.generate(cart.items.length, (index) {
                  final item = cart.items[index];
                  return [
                    '${index + 1}',
                    item.name,
                    item.quantity.toString(),
                    'OMR ${item.total.toStringAsFixed(2)}',
                  ];
                }),
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                cellAlignment: pw.Alignment.centerLeft,
              ),

              pw.SizedBox(height: 10),
              pw.Divider(),

              pw.Text("Payment Method:", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text("Cash: OMR ${cash.toStringAsFixed(2)}"),
              pw.Text("Card: OMR ${card.toStringAsFixed(2)}"),
              pw.Text("Other: OMR ${other.toStringAsFixed(2)}"),

              pw.SizedBox(height: 10),
              pw.Divider(),

              pw.Text("Summary:", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text("Sub Total: OMR ${subtotal.toStringAsFixed(2)}"),
              pw.Text("Discount: OMR ${discountAmount.toStringAsFixed(2)}"),
              pw.Text("Fee: OMR ${fee.toStringAsFixed(2)}"),
              pw.Text("Total: OMR ${total.toStringAsFixed(2)}"),
              pw.Text("Return: OMR ${returnAmount < 0 ? "0.00" : returnAmount.toStringAsFixed(2)}"),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) => pdf.save());
  }

  // Show dialog box
  Future<void> _showPrintOptionsDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Action'),
        content: Text('Do you want to Print, Save, or both?'),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _printInvoice(context);  // Only print
            },
            child: Text('Print'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _saveInvoiceLocally(context);  // Only save
            },
            child: Text('Save'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _printInvoice(context);  // Print and Save
              await _saveInvoiceLocally(context);
            },
            child: Text('Print & Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    final paid = cash + card + other;
    final total = 334.00 + 16.70; // You can calculate this dynamically
    final returnAmount = paid - total;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.green,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          centerTitle: true,
          title: Text("Invoice", style: TextStyle(color: Colors.white)),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset("assets/images/payment.png",
              height: isTablet ? 300 : 200,),
            SizedBox(height: 15,),
            CustomButton(
              text: "PRINT INVOICE",
              onPressedAsync: () async {
                await _showPrintOptionsDialog(context);  // Show dialog
              },
              radius: isTablet ? 6 : 4,
              bordercolor: Colors.black,
              bcolor: Colors.black,
              width: isTablet ? 250 : null, // wider button on tablet
              txtsize: isTablet ? 18 : 15,
            ),

            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                  text: "HOME",
                  onPressedAsync: () async {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Newinvoicescreen()));
                  },
                  width: isTablet ? 200 : 150,
                  radius: isTablet ? 6 : 4,
                  txtsize: isTablet ? 16 : 13,
                ),
                CustomButton(
                  text: "VIEW INVOICE",
                  onPressedAsync: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ViewInvoiceScreen(
                          cash: cash,
                          card: card,
                          other: other,
                        ),
                      ),
                    );
                  },
                  width: isTablet ? 200 : 150,
                  radius: isTablet ? 6 : 4,
                  txtsize: isTablet ? 16 : 13,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
