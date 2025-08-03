import 'package:expense_tracker/core/colors/colors.dart';
import 'package:expense_tracker/core/common/widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        color: AppColors.violet100,
        child: Center(
          child: Stack(
            children: [
              Text(
                'montra',
                style: TextStyle(
                  color: AppColors.light100,
                  fontSize: 56,
                  fontWeight: FontWeight.w400,
                  fontFamily: GoogleFonts.inter().fontFamily,
                ),
              ),
              Positioned(
                top: 10,
                left: 30,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    boxShadow: [
                      BoxShadow(
                        blurRadius: 40.0,
                        color: Colors.pinkAccent,
                        spreadRadius: 0.0,
                        offset: Offset(0.0, 5.0),
                      ),
                    ],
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
