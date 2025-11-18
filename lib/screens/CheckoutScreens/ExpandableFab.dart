import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExpandableFab extends StatefulWidget {
  final VoidCallback onDiscount;
  final VoidCallback onFee;

  const ExpandableFab({
    Key? key,
    required this.onDiscount,
    required this.onFee,
  }) : super(key: key);
  @override
  _ExpandableFabState createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
   Animation<double>? _rotation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );

    _rotation = Tween<double>(begin: 0.0, end: 0.125).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      _isOpen ? _controller.forward() : _controller.reverse();
    });
  }


  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        if (_isOpen)
          Positioned(
            bottom: 0,
            right: isTablet ? 100.w : 70.w,
            child: Row(
              children: [
                _fabItem(icon: Icons.percent, tooltip: "Discount", onPressed: widget.onDiscount),
                SizedBox(width: isTablet ? 24.w : 15.w),
                _fabItem(icon: Icons.note_add, tooltip: "Invoice", onPressed: () {}),
                SizedBox(width: isTablet ? 24.w : 15.w),
                _fabItem(icon: Icons.calculate, tooltip: "Calculator", onPressed: () {}),
                SizedBox(width: isTablet ? 24.w : 15.w),
                _fabItem(icon: Icons.payments, tooltip: "Fee", onPressed: widget.onFee),
              ].reversed.toList(),
            ),
          ),

        // FAB Button
        Positioned(
          bottom: 0,
          right: 0,
          child: AnimatedBuilder(
            animation: _rotation!,
            builder: (_, child) {
              return Transform.rotate(
                angle: _rotation!.value * 2 * math.pi,
                child: FloatingActionButton(
                  onPressed: _toggle,
                  backgroundColor: Colors.green,
                  mini: !isTablet, // full-size on tablet
                  elevation: 5,
                  child: Center(child: Icon(Icons.add, size: isTablet ? 25 : 25.sp, color: Colors.white)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _fabItem({required IconData icon, required String tooltip, required VoidCallback onPressed}) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Tooltip(
      message: tooltip,
      child: CircleAvatar(
        backgroundColor: Colors.green,
        radius: isTablet ? 30.r : 25.r, // adaptive radius
        child: IconButton(
          icon: Icon(icon, size: isTablet ? 25 : 24.w, color: Colors.white), // adaptive icon size
          padding: EdgeInsets.zero,
          onPressed: onPressed,
        ),
      ),
    );
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}


