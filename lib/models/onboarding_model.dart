import 'package:islami_app/ui/onbording_screens/onbording_Screen.dart';

class OnboardingModel {
  String imagePath;
  String title;
  String? body;

  OnboardingModel({
    required this.imagePath,
    required this.title,
    this.body

  });
  static final List<OnboardingModel>onboardingList=[
    OnboardingModel(
  title: "Welcome To Islmi App",
  imagePath:"assets/images/onbording_images/welcome.png"
  ),
    OnboardingModel(
        title: "Welcome To Islami",
        imagePath:"assets/images/onbording_images/mosque.png",
      body: "We Are Very Excited To Have You In Our Community"
    ),

    OnboardingModel(
        title: "Reading the Quran",
        imagePath:"assets/images/onbording_images/quran.png",
        body: "Read, and your Lord is the Most Generous"
    ),

    OnboardingModel(
        title: "Bearish",
        imagePath:"assets/images/onbording_images/sepha.png",
        body: "Praise the name of your Lord, the Most High"
    ),
    OnboardingModel(
        title: "Holy Quran Radio",
        imagePath:"assets/images/onbording_images/mieac.png",
        body: "You can listen to the Holy Quran Radio through the application for free and easily"
    ),


  ];

}