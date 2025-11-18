import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../colors/colors.dart';

void showToast(String message,double fontsize) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 1,
    backgroundColor: FColors.red,
    textColor: Colors.white,
    fontSize: fontsize,
  );
}




void showCustomToast({
  required String title,
  required String description,
  ToastificationType type = ToastificationType.success,
  ToastificationStyle style = ToastificationStyle.flat,
  Color primaryColor = Colors.white,
  Color backgroundColor = FColors.grab,
  Color foregroundColor = Colors.white,
}) {
  toastification.show(
    type: type,
    style: style,

    autoCloseDuration: const Duration(seconds: 5),
    title: Text(title,style: TextStyle(color: primaryColor),),
    description: RichText(text: TextSpan(text: description,style: TextStyle(color: primaryColor))),
    alignment: Alignment.topRight,
    direction: TextDirection.ltr,
    animationDuration: const Duration(milliseconds: 300),
    animationBuilder: (context, animation, alignment, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    icon: const Icon(Icons.check),

    showIcon: true, // Show or hide the icon
    primaryColor: primaryColor,
    backgroundColor: backgroundColor,
    foregroundColor: foregroundColor,
    borderSide: BorderSide(color: FColors.grab),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(
        color: Color(0x07000000),
        blurRadius: 16,
        offset: Offset(0, 16),
        spreadRadius: 0,
      )
    ],
    showProgressBar: false,

    closeButton: ToastCloseButton(
      showType: CloseButtonShowType.onHover,
      buttonBuilder: (context, onClose) {
        return OutlinedButton.icon(
          onPressed: onClose,
          icon: const Icon(Icons.close, size: 20),
          label: const Text('Close'),
        );
      },
    ),

    closeOnClick: false,
    pauseOnHover: true,
    dragToClose: true,
    applyBlurEffect: false,
    callbacks: ToastificationCallbacks(
      onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
      onCloseButtonTap: (toastItem) => print('Toast ${toastItem.id} close button tapped'),
      onAutoCompleteCompleted: (toastItem) => print('Toast ${toastItem.id} auto complete completed'),
      onDismissed: (toastItem) => print('Toast ${toastItem.id} dismissed'),
    ),
  );
}


