import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/profile.controller.dart';
import '../main_screen.dart';
import '../profile/setup_profile_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 1800),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _scaleAnimation = Tween<double>(
      begin: 0.92,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _startSplash();
  }

  Future<void> _startSplash() async {
    await _controller.forward();

    await Future.delayed(const Duration(milliseconds: 1400));

    final ProfileController profileController = Get.find<ProfileController>();

    if (profileController.name.value.isEmpty) {
      Get.offAll(() => const SetupProfilePage());
    } else {
      Get.offAll(() => const MainScreen());
    }
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,

            child: ScaleTransition(
              scale: _scaleAnimation,

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withValues(alpha: 0.08),

                          blurRadius: 80,

                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Image.asset(
                      "assets/extremis_logo_dark.png",

                      width: 300,

                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 10),

                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.4, end: 1),

                    duration: const Duration(milliseconds: 1200),

                    curve: Curves.easeInOut,

                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,

                        child: Container(
                          width: 180,
                          height: 2.2,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),

                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,

                                Colors.green.withValues(alpha: 0.95),

                                Colors.cyanAccent.withValues(alpha: 0.8),

                                Colors.transparent,
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withValues(alpha: 0.30),

                                blurRadius: 18,

                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      );
                    },

                    onEnd: () {
                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Loading...",

                    style: TextStyle(
                      color: Colors.grey.shade500,

                      fontSize: 13,

                      letterSpacing: 1.5,

                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
