import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/screens/Auth/LoginScreen.dart';
import 'dart:math';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _logoScale = 0.0;
  double _greenScale = 0.0;
  double _fadeOpacity = 1.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() => _logoScale = 2.0);
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _greenScale = 1.0);
    });

    Future.delayed(const Duration(milliseconds: 4600), () {
      setState(() => _fadeOpacity = 0.0);
    });

    Future.delayed(const Duration(milliseconds: 5000), () {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 1000),
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    final size = MediaQuery.of(context).size;
    final diagonal = sqrt(size.width * size.width + size.height * size.height);

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedOpacity(
        opacity: _fadeOpacity,
        duration: const Duration(milliseconds: 800),
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Optional: Animated green expansion
              // AnimatedContainer(
              //   duration: const Duration(milliseconds: 2200),
              //   curve: Curves.easeInOut,
              //   width: diagonal * _greenScale,
              //   height: diagonal * _greenScale,
              //   decoration: BoxDecoration(
              //     color: Colors.green,
              //     borderRadius: BorderRadius.circular(55.r),
              //   ),
              // ),

              AnimatedPadding(
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOut,
                padding: EdgeInsets.only(
                  bottom: _greenScale == 0 ? 0 : 300.h,
                ),
                child: AnimatedScale(
                  scale: _logoScale,
                  duration: const Duration(milliseconds: 1000),
                  curve: Curves.easeOutBack,
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 160.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
