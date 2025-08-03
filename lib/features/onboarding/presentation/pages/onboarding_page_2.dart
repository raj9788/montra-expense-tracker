import 'package:expense_tracker/core/Text/text.dart';
import 'package:expense_tracker/core/colors/colors.dart';
import 'package:expense_tracker/core/common/widgets/custom_scaffold.dart';
import 'package:expense_tracker/core/res/media_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(MediaRes.onboardingPage2Image),
              Text(
                'Know where your money goes',
                style: AppText.title1,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 17),
              Text(
                'Track your transaction easily, with categories and financial report ',
                style: AppText.regular2.copyWith(color: Colors.grey[700]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(AppColors.violet100),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(),
                  alignment: Alignment.center,
                  child: Text(
                    'Sign Up',
                    style: AppText.title3.copyWith(color: AppColors.light100),
                  ),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(AppColors.violet20),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(),
                  alignment: Alignment.center,
                  child: Text(
                    'Login',
                    style: AppText.title3.copyWith(color: AppColors.violet100),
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
