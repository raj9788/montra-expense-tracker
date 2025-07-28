import 'package:expense_tracker/core/res/media_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            'D:\Code\expense_tracker\assets\images\gain_total_control.svg',
            width: 100,
            height: 100,
          ),
          Text('Hello World'),
        ],
      ),
    );
  }
}
