import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:tech_solutionor_pos/Models/Invoice.dart';
import 'package:tech_solutionor_pos/customs/Functions/Functions.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindInvoice/InvoiceDetailsScreen.dart';

class InvoiceCard extends StatelessWidget {
  final Invoice invoice;
  InvoiceCard({required this.invoice});

  Color _getLabelColor(String type) {
    switch (type) {
      case 'sale':
        return Colors.green.shade100;
      case 'purchase':
        return Colors.orange.shade100;
      case 'expense':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  String _getLabelText(String type) {
    switch (type) {
      case 'sale':
        return 'SALE';
      case 'purchase':
        return 'PURCHASE';
      case 'expense':
        return 'EXPENSE';
      default:
        return type.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => InvoiceDetailsScreen(invoice: invoice),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.blue.shade50),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(invoice.customerName, style: TextStyle(fontWeight: FontWeight.bold)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(invoice.id, style: TextStyle(fontSize: 12)),
                    Text(invoice.date.toShortDateString(), style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 6),
            Container(
              margin: EdgeInsets.only(bottom: 6),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getLabelColor(invoice.type),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                _getLabelText(invoice.type),
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total\n${invoice.total.toStringAsFixed(2)}'),
                Text('Balance\n${invoice.balance.toStringAsFixed(2)}'),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.print, color: Colors.red),
                      onPressed: () async {
                        final pdf = await Functions().generateInvoicePdf(invoice);
                        await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.share, color: Colors.blue),
                      onPressed: () async {
                        final pdf = await Functions().generateInvoicePdf(invoice);
                        final bytes = await pdf.save();
                        final tempDir = await Printing.sharePdf(bytes: bytes, filename: 'Invoice-${invoice.id}.pdf');
                      },
                    ),
                    Icon(Icons.more_vert, size: 20),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
