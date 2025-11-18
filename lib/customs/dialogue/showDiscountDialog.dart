import 'package:flutter/material.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';
import 'package:tech_solutionor_pos/customs/customtextfeild.dart';

class Dialogs {

  static Future<void> showDiscountDialog(BuildContext context, CartProvider cart) async {
    final discountController = TextEditingController();
    bool isPercentage = false;

    await showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text("Apply Discount to Cart"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Toggle Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
               
                      Expanded(
                        child: CustomButton(text: "% Disc", 
                            onPressedAsync: ()async{
                          setState(()=> isPercentage=true);
                            },
                          bcolor: isPercentage ? Colors.green : Colors.grey[300],
                          fcolor: isPercentage ? Colors.white : Colors.black,
                          txtsize: 15,
                          bordercolor: isPercentage ? Colors.green : Colors.grey[300],
                        ),
                      ),
                      SizedBox(width: 3,),
                      Expanded(
                        child: CustomButton(text: "Amt Disc",
                          onPressedAsync: ()async{
                            setState(()=> isPercentage=false);
                          },
                          bcolor: !isPercentage ? Colors.green : Colors.grey[300],
                          fcolor: !isPercentage ? Colors.white : Colors.black,
                          txtsize: 15,
                          bordercolor: !isPercentage ? Colors.green : Colors.grey[300],

                        ),
                      ),
                    ],
                  ),
               
                  const SizedBox(height: 12),

                  // Single Input Field
                  CustomTextField(
                    controller: discountController,
                    keyboardType: TextInputType.number,
                    hintText: isPercentage ? "Enter Discount (%)" : "Enter Discount (OMR)",
                    borderRadius: 4,
                  ),
                ],
              ),
              actions: [
                CustomButton(
                  text: "Apply Discount",
                  onPressedAsync: () async {
                    final discountValue = double.tryParse(discountController.text) ?? 0;
                    cart.applyDiscount(discountValue, percentage: isPercentage);
                    Navigator.pop(context);
                  },
                ),
                Center(
                  child: TextButton(
                    child: Text("Cancel"),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static Future<void> showFeeDialog(BuildContext context, CartProvider cart) async {
    final controller = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Apply Fee to Cart"),

          content:
              CustomTextField(
                controller: controller,
                keyboardType: TextInputType.number,
                hintText: "Fee Amount (OMR)",
                borderRadius: 4,

              ),
          // TextField(
          //   controller: controller,
          //   keyboardType: TextInputType.number,
          //   decoration: InputDecoration(labelText: 'Fee Amount (OMR)'),
          // ),
          actions: [

            // ElevatedButton(
            //   child: Text("Apply Fee"),
            //   onPressed: () {
            //     cart.applyFee(double.tryParse(controller.text) ?? 0);
            //     Navigator.pop(context);
            //   },
            // ),
            CustomButton(text: "Apply Fee",
                onPressedAsync: ()async{
              cart.applyFee(double.tryParse(controller.text)?? 0);
              Navigator.pop(context);
                },
            ),
            Center(
              child: TextButton(
                child: Text("Cancel"),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        );
      },
    );
  }

}
