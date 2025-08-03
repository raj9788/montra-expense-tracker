import 'package:expense_tracker/core/Text/text.dart';
import 'package:expense_tracker/core/colors/colors.dart';
import 'package:expense_tracker/core/common/widgets/custom_scaffold.dart';
import 'package:expense_tracker/core/res/media_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
  final String title;
  final String subtitle;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(imagePath),
                    Text(
                      title,
                      style: AppText.title1,
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 25),
                    Text(
                      subtitle,
                      style: AppText.regular2.copyWith(color: Colors.grey[700]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColors.violet100),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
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
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColors.violet20),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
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
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
