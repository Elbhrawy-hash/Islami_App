import 'package:flutter/material.dart';
import 'package:islami_app/models/sures_data.dart';
import 'package:islami_app/provider/most_recant_provider.dart';
import 'package:islami_app/utils/app_assets.dart' show AppAssets;
import 'package:islami_app/utils/app_color.dart';
import 'package:islami_app/utils/app_styels.dart';
import 'package:islami_app/utils/sheard_prefrence.dart';
import 'package:provider/provider.dart';

class MostRecentWidget extends StatefulWidget {
  MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MostRecantProvider>().ReadSureIndex();
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var mostRecantProvider = Provider.of<MostRecantProvider>(context);
    return Visibility(
      visible: mostRecantProvider.mostRecentList.isNotEmpty,
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Most Recently  ", style: AppStyels.bold16White),
          SizedBox(
            height: height * 0.16,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColor.goldColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              QuranData.surahNamesArabic[
                              mostRecantProvider.mostRecentList[index]],
                              style: AppStyels.bold24black,
                            ),
                            Text(
                              QuranData.surahNamesEnglish[
                              mostRecantProvider.mostRecentList[index]],
                              style: AppStyels.bold24black,
                            ),
                            Text(
                              "${QuranData.surahVerses[mostRecantProvider.mostRecentList[index]]} Verses  ",
                              style: AppStyels.bold14black,
                            ),
                          ],
                        ),
                        Image.asset(AppAssets.mostRcentBng),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.04);
              },
              itemCount: mostRecantProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}