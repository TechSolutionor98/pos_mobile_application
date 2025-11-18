import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:tech_solutionor_pos/Models/Invoice.dart';
import 'package:tech_solutionor_pos/customs/Functions/Functions.dart';

class InvoiceDetailsScreen extends StatelessWidget {
  final Invoice invoice;
  const InvoiceDetailsScreen({required this.invoice});

  String _getInvoiceTitle(String type) {
    switch (type.toLowerCase()) {
      case 'sale':
        return 'Sale';
      case 'purchase':
        return 'Purchase';
      case 'expense':
        return 'Expense';
      default:
        return 'Invoice';
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: Text('${_getInvoiceTitle(invoice.type)} Invoice'),
      
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Bill To:", style: TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text(invoice.customerName),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("Invoice No ${invoice.id}", style: TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text("Date: ${invoice.date.toShortDateString()}")
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 20),
                      Table(
                        border: TableBorder.all(color: Colors.grey.shade300),
                        columnWidths: {
                          0: FixedColumnWidth(30),
                          1: FlexColumnWidth(),
                          2: FixedColumnWidth(70),
                          3: FixedColumnWidth(70),
                          4: FixedColumnWidth(70),
                        },
                        children: [
                          TableRow(
                            decoration: BoxDecoration(color: Colors.grey.shade200),
                            children: [
                              _tableCell('#', isHeader: true),
                              _tableCell('Item Name', isHeader: true),
                              _tableCell('Qty', isHeader: true),
                              _tableCell('Price/Unit', isHeader: true),
                              _tableCell('Amt', isHeader: true),
                            ],
                          ),
                          // Placeholder row
                          TableRow(children: [
                            _tableCell('1'),
                            _tableCell('Sample Item'),
                            _tableCell('1'),
                            _tableCell(invoice.total.toStringAsFixed(2)),
                            _tableCell(invoice.total.toStringAsFixed(2)),
                          ])
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Amount in words -', style: TextStyle(fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('Four Thousand Seven Hundred and Twenty Five Rupees only'),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _amountRow('Sub Total', '0.00'),
                              _amountRow('Total', invoice.total.toStringAsFixed(2), isBold: true),
                              _amountRow('Balance Due', invoice.balance.toStringAsFixed(2)),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Payment Summary", style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 16),
                      _inputRow("Customer Name", invoice.customerName),
                      _inputRow("Invoice Amount", invoice.total.toStringAsFixed(2)),
                      _inputRow("Received (if any)", invoice.total.toStringAsFixed(2)),
                      if (invoice.cashAmount > 0)
                        _inputRow("Cash In Hand", 'OMR ${invoice.cashAmount.toStringAsFixed(2)}'),
                      if (invoice.cardAmount > 0)
                        _inputRow("Cash In Bank", 'OMR ${invoice.cardAmount.toStringAsFixed(2)}'),

                      SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child:Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Balance Due",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            Text(
                              "OMR ${invoice.balance.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
      
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                        icon: Icon(Icons.print,color: Colors.white,),
                        label: Text("Print",style: TextStyle(color: Colors.white),),
                        onPressed: () async {
                          final pdf = await Functions().generateInvoicePdf(invoice);
                          await Printing.layoutPdf(onLayout: (format) async => pdf.save());
                        },
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                        icon: Icon(Icons.share,color: Colors.white,),
                        label: Text("Share",style: TextStyle(color: Colors.white),),
                        onPressed: () async {
                          final pdf = await Functions().generateInvoicePdf(invoice);
                          final bytes = await pdf.save();
                          await Printing.sharePdf(bytes: bytes, filename: 'Invoice-${invoice.id}.pdf');
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }

  Widget _amountRow(String label, String amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            ': OMR $amount',
            style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          )
        ],
      ),
    );
  }

  Widget _inputRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
          SizedBox(height: 4),
          TextFormField(
            initialValue: value,
            readOnly: true,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }
}

extension DateFormatter on DateTime {
  String toShortDateString() {
    return '${this.day} ${_monthName(this.month)}, ${this.year}';
  }

  String _monthName(int m) => [
    '',
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ][m];
}
