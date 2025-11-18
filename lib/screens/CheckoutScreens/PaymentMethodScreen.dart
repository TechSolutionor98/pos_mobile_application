import 'package:flutter/material.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/customs/toast.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/InvoiceScreens/PaymentInvoiceScreen.dart';

class PaymentMethodScreen extends StatefulWidget {
  final double totalAmount;

  const PaymentMethodScreen({super.key, required this.totalAmount});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String selectedMethod = 'Card';
  double cash = 0.0;
  double card = 0.0;
  double other = 0.0;
  String input = '';
  bool showManualInput = false;

  final List<String> cashPresetAmounts = ['0.25', '0.50', '5', '10', '20', '50', '100', '200', '500', '1000'];

  void onKeyboardTap(String value) {
    setState(() {
      if (value == '<') {
        if (input.isNotEmpty) input = input.substring(0, input.length - 1);
      } else {
        if (value == '.' && input.contains('.')) return;
        if (input.length >= 10) return;
        input += value;
      }

      double enteredAmount = double.tryParse(input) ?? 0.0;

      if (selectedMethod == 'Cash') {
        cash = enteredAmount;
      } else if (selectedMethod == 'Card') {
        card = enteredAmount;
      } else {
        other = enteredAmount;
      }
    });
  }

  void onCashPresetTap(String value) {
    setState(() {
      double enteredAmount = double.tryParse(value) ?? 0.0;
      cash += enteredAmount;
      input = cash.toStringAsFixed(2);
    });
  }


  @override
  Widget build(BuildContext context) {
    double totalPaid = cash + card + other;
    double remaining = (widget.totalAmount - totalPaid).clamp(0, double.infinity);
    final isTablet = MediaQuery.of(context).size.width > 600;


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
          title: Text("Payment Method", style: TextStyle(color: Colors.white)),
        ),
        body: Column(
          children: [
            SizedBox(height: 10),
            // Payment Tabs
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  buildTab('Card'),
                  buildTab('Cash'),
                  buildTab('Other'),
                ],
              ),
            ),
      
            SizedBox(height: 30),
            // Total Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text("Total:", style: TextStyle(fontSize: 18)),
                  SizedBox(width: 8),
                  Text(
                    widget.totalAmount.toStringAsFixed(0),
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        input,
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ),
                  )
                ],
              ),
            ),
      
            SizedBox(height: 10),
      
            // Cash Amount Info (Remaining Container Restored)
      // Remaining Amount Container
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  )
                ],
              ),
              child: Row(
                children: [
                  Text("Remaining", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          remaining.toStringAsFixed(2),
                          style: TextStyle(color: Colors.green.shade800, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      
      // Return Change Container (if applicable)
            if (totalPaid > widget.totalAmount)
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.green.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.reply, color: Colors.green.shade800, size: 18),
                    SizedBox(width: 6),
                    Text("Return", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    Spacer(),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          (totalPaid - widget.totalAmount).toStringAsFixed(2),
                          style: TextStyle(color: Colors.green.shade800, fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      
      
      
            SizedBox(height: 10),
      
            if (selectedMethod == 'Cash')
              GestureDetector(
                onTap: () => setState(() => showManualInput = !showManualInput),
                child: Padding(
                  padding: const EdgeInsets.only(right: 20, bottom: 8),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      showManualInput ? "Use Preset Amounts" : "Insert Manually",
                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),

            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: isTablet ? 40 : 30, vertical: 10),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return GridView.count(
                      crossAxisCount: isTablet ? 6 : 3, // more buttons per row on tablet
                      mainAxisSpacing: isTablet ? 10 : 6,
                      crossAxisSpacing: isTablet ? 10 : 6,
                      childAspectRatio: isTablet ? 1.1 : 1.4, // shrink tablet button height
                      padding: EdgeInsets.symmetric(horizontal: isTablet ? 40 : 20),
                      shrinkWrap: true,
                      children: selectedMethod == 'Cash' && !showManualInput
                          ? [
                        ...cashPresetAmounts.map((val) => GestureDetector(
                          onTap: () => onCashPresetTap(val),
                          child: Container(
                            margin: EdgeInsets.all(isTablet ? 10 : 6),
                            decoration: BoxDecoration(
                              color: Colors.green.shade400,
                              borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
                            ),
                            child: Center(
                              child: Text(
                                val,
                                style: TextStyle(
                                    fontSize: isTablet ? 20 : 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        )),
                        // Add Clear Button
                        GestureDetector(
                          onTap: () => setState(() {
                            input = input.isNotEmpty ? input.substring(0, input.length - 1) : '';
                            cash = double.tryParse(input) ?? 0.0;
                          }),
                          child: Container(
                            margin: EdgeInsets.all(isTablet ? 10 : 6),
                            decoration: BoxDecoration(
                              color: Colors.green.shade400,
                              borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
                            ),
                            child: Center(
                              child: Text(
                                '<',
                                style: TextStyle(
                                    fontSize: isTablet ? 28 : 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        )
                      ]
                          : ['1','2','3','4','5','6','7','8','9','.','0','<'].map((val) {
                        return GestureDetector(
                          onTap: () => onKeyboardTap(val),
                          child: Container(
                            margin: EdgeInsets.all(isTablet ? 10 : 6),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
                            ),
                            child: Center(
                              child: Text(
                                val,
                                style: TextStyle(
                                    fontSize: isTablet ? 28 : 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ),
      
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(child: Text("${cash.toStringAsFixed(1)} (Cash)", overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(child: Text("${card.toStringAsFixed(1)} (Card)", overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(child: Text("${other.toStringAsFixed(1)} (Others)", overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      
            SizedBox(height: 16),
      
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  CustomButton(
                    text: "PAY NOW",
                    onPressedAsync: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentInvoiceScreen(
                            cash: cash,
                            card: card,
                            other: other,
                          ),
                        ),
                      );
                      showCustomToast(title: "Payment Successful", description: "Print the invoice");
                    },
                    width: 120,
                    txtsize: 15,
                  ),
                  Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(totalPaid.toStringAsFixed(1), style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(width: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(remaining.toStringAsFixed(1), style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
      
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildTab(String label) {
    final isSelected = selectedMethod == label;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedMethod = label;
            input = '';
            showManualInput = false;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isSelected ? Colors.white : Colors.transparent,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.green : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
