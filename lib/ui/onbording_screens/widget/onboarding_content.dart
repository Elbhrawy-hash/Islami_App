import 'package:flutter/widgets.dart';
import 'package:islami_app/models/onboarding_model.dart';
import 'package:islami_app/utils/app_color.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingModel onboarding;
  const OnboardingContent({super.key, required this.onboarding});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(onboarding.imagePath),
        Spacer(),
        Text(
          onboarding.title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: .bold,
            color: AppColor.goldColor
          ),
        ),
        Spacer(),
        if(onboarding.body!=null)...{
        Text(
          textAlign: .center,
          onboarding.body!,
          style: TextStyle(
              fontSize: 20,
              fontWeight: .bold,
              color: AppColor.goldColor
          ),
        ),
        Spacer(),
        }
      ],
    );
  }
}
