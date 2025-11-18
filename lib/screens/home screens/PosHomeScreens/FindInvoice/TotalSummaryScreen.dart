import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class TotalSummaryScreen extends StatelessWidget {
  final String title;
  final int totalInvoices;
  final double totalAmount;
  final double cashInHand;
  final double cashInBank;
  final double dueBalance;
  final double returnAmount;
  final double expenses;
  final bool isExpense;
  final double? saleTotal;
  final double? purchaseTotal;
  final double? expenseTotal;

  const TotalSummaryScreen({
    super.key,
    required this.title,
    required this.totalInvoices,
    required this.totalAmount,
    required this.cashInHand,
    required this.cashInBank,
    required this.dueBalance,
    required this.returnAmount,
    required this.expenses,
    this.isExpense = false,
    this.saleTotal,
    this.purchaseTotal,
    this.expenseTotal,
  });

  bool get isAll => title.toLowerCase() == 'all';

  @override
  Widget build(BuildContext context) {
    final now = DateFormat('yyyy-MM-dd – kk:mm').format(DateTime.now());

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.green.shade50,
        appBar: AppBar(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: Text("$title Invoice"),
          actions: [
            IconButton(
              icon: Icon(Icons.print, color: Colors.red,),
              onPressed: () async {
                final pdf = await _generatePdf(now);
                await Printing.layoutPdf(
                    onLayout: (format) async => pdf.save());
              },
            ),
            IconButton(
              icon: Icon(Icons.share, color: Colors.blue,),
              onPressed: () async {
                final pdf = await _generatePdf(now);
                final bytes = await pdf.save();
                await Printing.sharePdf(
                    bytes: bytes, filename: '$title-summary.pdf');
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Company Logo
                    Image.asset('assets/images/logoo.png', height: 70),
                    const SizedBox(height: 10),

                    // Company Info
                    Text("Tech Solutionor", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("123 Main Road, Muscat, Oman", style: TextStyle(color: Colors.grey[700])),
                    Text("Phone: +968-1234-5678", style: TextStyle(color: Colors.grey[700])),
                    const SizedBox(height: 20),

                    // Title Section
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text("INVOICE SUMMARY", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800])),
                          const SizedBox(height: 4),
                          Text("Date: $now", style: TextStyle(fontStyle: FontStyle.italic, fontSize: 13)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Data Table
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DataTable(
                        headingRowColor: MaterialStateProperty.all(Colors.green.shade100),
                        headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                        dataTextStyle: const TextStyle(fontSize: 14),
                        columnSpacing: 24,
                        columns: const [
                          DataColumn(label: Text('Label')),
                          DataColumn(label: Text('Value')),
                        ],
                        rows: [
                          _dataRow("Invoice Type", title),
                          _dataRow("Total Invoices", totalInvoices.toString()),
                          if (isAll) ...[
                            _dataRow("Total Sales", "OMR ${saleTotal?.toStringAsFixed(2) ?? '0.00'}"),
                            _dataRow("Total Purchases", "OMR ${purchaseTotal?.toStringAsFixed(2) ?? '0.00'}"),
                            _dataRow("Total Expenses", "OMR ${expenseTotal?.toStringAsFixed(2) ?? '0.00'}"),
                            DataRow(
                              cells: [
                                DataCell(Text("Overall Total", style: TextStyle(fontWeight: FontWeight.bold))),
                                DataCell(Text("OMR ${totalAmount.toStringAsFixed(2)}", style: TextStyle(fontWeight: FontWeight.bold))),
                              ],
                            ),
                          ] else ...[
                            _dataRow("Total $title", "OMR ${totalAmount.toStringAsFixed(2)}"),
                            if (!isExpense) _dataRow("Cash In Hand", "OMR ${cashInHand.toStringAsFixed(2)}"),
                            if (!isExpense) _dataRow("Cash In Bank", "OMR ${cashInBank.toStringAsFixed(2)}"),
                            if (!isExpense) _dataRow("Due Balance", "OMR ${dueBalance.toStringAsFixed(2)}"),
                            if (!isExpense) _dataRow("Returns", "OMR ${returnAmount.toStringAsFixed(2)}"),
                            if (isExpense) _dataRow("Expenses", "OMR ${expenses.toStringAsFixed(2)}"),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Signature / Footer Section (optional)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Authorized Signature",
                        style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[600]),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 1,
                      width: 150,
                      color: Colors.grey,
                      margin: const EdgeInsets.only(top: 4),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static DataRow _dataRow(String label, String value) {
    return DataRow(cells: [
      DataCell(Text(label)),
      DataCell(Text(value, style: const TextStyle(fontWeight: FontWeight.w600))),
    ]);
  }

  Future<pw.Document> _generatePdf(String now) async {
    final pdf = pw.Document();
    final logoBytes = await rootBundle.load('assets/images/logoo.png');
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Company Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Image(logoImage, height: 60),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text("Tech Solutionor", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                      pw.Text("123 Main Road, Muscat, Oman"),
                      pw.Text("Phone: +968-1234-5678"),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 16),
              pw.Divider(thickness: 1),
              pw.SizedBox(height: 8),

              // Summary Heading
              pw.Text("INVOICE SUMMARY", style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.Text("Generated on: $now", style: pw.TextStyle(fontSize: 10, color: PdfColors.grey)),

              pw.SizedBox(height: 16),
              _buildSummaryTable(),

              pw.SizedBox(height: 32),
              pw.Align(
                alignment: pw.Alignment.bottomRight,
                child: pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: 'Invoice:$title|Total:$totalAmount|Date:$now',
                  width: 60,
                  height: 60,
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  pw.Widget _buildSummaryTable() {
    final headers = ['Description', 'Amount'];
    final data = <List<String>>[];

    if (isAll) {
      data.add(['Total Sales', 'OMR ${saleTotal?.toStringAsFixed(2) ?? '0.00'}']);
      data.add(['Total Purchases', 'OMR ${purchaseTotal?.toStringAsFixed(2) ?? '0.00'}']);
      data.add(['Total Expenses', 'OMR ${expenseTotal?.toStringAsFixed(2) ?? '0.00'}']);
      data.add(['Overall Total', 'OMR ${totalAmount.toStringAsFixed(2)}']);
    } else {
      data.add(['Total $title', 'OMR ${totalAmount.toStringAsFixed(2)}']);
      if (!isExpense) {
        data.add(['Cash In Hand', 'OMR ${cashInHand.toStringAsFixed(2)}']);
        data.add(['Cash In Bank', 'OMR ${cashInBank.toStringAsFixed(2)}']);
        data.add(['Due Balance', 'OMR ${dueBalance.toStringAsFixed(2)}']);
        data.add(['Returns', 'OMR ${returnAmount.toStringAsFixed(2)}']);
      } else {
        data.add(['Expenses', 'OMR ${expenses.toStringAsFixed(2)}']);
      }
    }

    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400),
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Table.fromTextArray(
        headers: headers,
        data: data,
        headerStyle: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          fontSize: 12,
          color: PdfColors.white,
        ),
        headerDecoration: pw.BoxDecoration(color: PdfColors.green800),
        cellStyle: pw.TextStyle(fontSize: 11),
        cellAlignment: pw.Alignment.centerLeft,
        border: pw.TableBorder.symmetric(
          inside: pw.BorderSide(color: PdfColors.grey300),
          outside: pw.BorderSide.none,
        ),
        columnWidths: {
          0: const pw.FlexColumnWidth(2),
          1: const pw.FlexColumnWidth(1),
        },
      ),
    );
  }

}

