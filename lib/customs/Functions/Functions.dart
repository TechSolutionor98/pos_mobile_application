import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:tech_solutionor_pos/Models/Invoice.dart';

class Functions {
  Future<pw.Document> generateInvoicePdf(Invoice invoice) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        margin: pw.EdgeInsets.all(32),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("Sale Invoice", style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 16),

            // Header
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("Bill To:", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(invoice.customerName),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text("Invoice No: ${invoice.id}", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text("Date: ${_formatDate(invoice.date)}")
                  ],
                )
              ],
            ),

            pw.SizedBox(height: 24),

            // Item Table
            pw.Table.fromTextArray(
              cellAlignment: pw.Alignment.centerLeft,
              headerDecoration: pw.BoxDecoration(color: PdfColor.fromInt(0xFFEFEFEF)),
              cellPadding: pw.EdgeInsets.all(8),
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              headers: ['#', 'Item Name', 'Qty', 'Price/Unit', 'GST', 'Amt'],
              data: [
                ['1', 'Sample Item', '1', invoice.total.toStringAsFixed(2), '0%', invoice.total.toStringAsFixed(2)],
              ],
            ),

            pw.SizedBox(height: 20),

            // Amount and Totals
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  flex: 2,
                  child: pw.Container(
                    padding: pw.EdgeInsets.all(10),
                    decoration: pw.BoxDecoration(
                      color: PdfColor.fromInt(0xFFF5F5F5),
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Text(
                      'Amount in words -\nFour Thousand Seven Hundred and Twenty Five Rupees only',
                      style: pw.TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                pw.SizedBox(width: 20),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                    children: [
                      _summaryRow('Sub Total', invoice.total.toStringAsFixed(2)),
                      _summaryRow('Total', invoice.total.toStringAsFixed(2), isBold: true),
                      _summaryRow('Balance Due', invoice.balance.toStringAsFixed(2), color: PdfColor.fromInt(0xFF388E3C)),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 30),

            // Payment Summary
            pw.Text("Payment Summary", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 12),
            _summaryRow("Invoice Amount", invoice.total.toStringAsFixed(2)),
            _summaryRow("Received (Cash)", invoice.cashAmount.toStringAsFixed(2)),
            _summaryRow("Received (Card)", invoice.cardAmount.toStringAsFixed(2)),
            _summaryRow("Total Received", (invoice.cashAmount + invoice.cardAmount).toStringAsFixed(2)),
            _summaryRow("Balance Due", invoice.balance.toStringAsFixed(2), color: PdfColor.fromInt(0xFF388E3C)),
          ],
        ),
      ),
    );

    return pdf;
  }

  pw.Widget _summaryRow(String label, String value, {bool isBold = false, PdfColor? color}) {
    return pw.Container(
      margin: pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: pw.TextStyle(fontSize: 10, fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
          pw.Text('OMR $value', style: pw.TextStyle(fontSize: 10, fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal, color: color)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${date.day} ${months[date.month]}, ${date.year}';
  }
}

// this is a PDf forment