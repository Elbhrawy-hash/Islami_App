import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islami_app/models/onboarding_model.dart';
import 'package:islami_app/ui/onbording_screens/widget/onboarding_content.dart';
import 'package:islami_app/utils/app_color.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:islami_app/utils/app_route.dart';
import 'package:islami_app/utils/sheard_prefrence.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage=0;
  @override
  void initState() {
  _pageController=PageController();
    super.initState();
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: AppColor.blackColor,
     body: SafeArea(
       child: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 16),
         child: Column(
           spacing: 24,
           children: [
             Image.asset("assets/images/onbording_images/head.png"),
             Expanded(

               child: PageView.builder(
                 onPageChanged: (value) {
                   setState(() {
                     _currentPage=value;
                   });

                 },
                 controller: _pageController,
                   itemBuilder: (context, index) =>
                       OnboardingContent(onboarding:OnboardingModel.onboardingList[index] ),
                 itemCount: OnboardingModel.onboardingList.length,
               ),
             ),
             SafeArea(
               top: false,
               child: Row(
                 mainAxisAlignment: .spaceBetween,
                 children: [
                   _currentPage!=0?
                   TextButton(
                       onPressed: (){
                         _pageController.previousPage(
                             duration: const Duration(milliseconds: 300)
                             , curve: Curves.easeInOutSine);
                       },
                       child:
                       Text(
                       "Back",
                         style: TextStyle(
                             fontSize: 16,
                             fontWeight: .bold,
                             color: AppColor.goldColor
                         ),
                       ),
                   ):Container()
                   ,
               DotsIndicator(
             dotsCount:OnboardingModel.onboardingList.length ,
             position: _currentPage.toDouble(),
             decorator: DotsDecorator(
               activeColor:AppColor.goldColor ,
               size: const Size.square(9.0),
               activeSize: const Size(18.0, 9.0),
               activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
             ),
           ),
       _currentPage!=OnboardingModel.onboardingList.length-1?
                   TextButton(
                     onPressed: (){
                       _pageController.nextPage(duration: const Duration(milliseconds: 300),
                           curve: Curves.easeInOutSine);
                     },
                     child:

                     Text(
                       "Next",
                       style: TextStyle(
                           fontSize: 16,
                           fontWeight: .bold,
                           color: AppColor.goldColor
                       ),
                     )
                   ):
       TextButton(
           onPressed: ()async{
            await SharedPrefs.setBool(SharedPreferenceKeys.onboardingSeen, true);
             if(!mounted) return;
               Navigator.of(context).pushReplacementNamed(AppRoute
                   .homeRouteName);

           },
           child:

           Text(
             "Finish",
             style: TextStyle(
                 fontSize: 16,
                 fontWeight: .bold,
                 color: AppColor.goldColor
             ),
           )
       )

                 ],
               ),
             )
           ],
         ),
       ),
     ),
    );
  }
}
