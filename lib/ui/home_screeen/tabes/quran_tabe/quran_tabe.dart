import 'package:flutter/material.dart';
import 'package:islami_app/models/sures_data.dart';
import 'package:islami_app/ui/home_screeen/tabes/quran_tabe/widget/most_recent_widget.dart';
import 'package:islami_app/ui/home_screeen/tabes/quran_tabe/widget/sure_list.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_color.dart';
import 'package:islami_app/utils/app_route.dart';
import 'package:islami_app/utils/app_styels.dart';
import 'package:islami_app/utils/sheard_prefrence.dart';

class QuranTabe extends StatefulWidget {
  QuranTabe({super.key});

  @override
  State<QuranTabe> createState() => _QuranTabeState();
}

class _QuranTabeState extends State<QuranTabe> {
  List<int> filterSure = List.generate(114, (index) => index);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            onChanged: (String text) {
              searchBySureName(text);
            },
            cursorColor: AppColor.goldColor,
            style: TextStyle(color: AppColor.whiteColor),
            decoration: InputDecoration(
              enabledBorder: borderDecoration(),
              focusedBorder: borderDecoration(),
              prefixIcon: Image.asset(AppAssets.searchIcon),
              hintText: "Sura Name",
              hintStyle: AppStyels.bold16White,

            ),
          ),
          MostRecentWidget(),
          Text("Sura List", style: AppStyels.bold16White),
          Expanded(
            child:filterSure.isEmpty?
                Center(child: Text("Not Found",style:
                AppStyels.bold20Withe,),)
            :ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    //todo save sure index at shard prefs
                    SharedPrefs.saveSuraIndex(filterSure[index]);
                    Navigator.of(context).pushNamed(
                      AppRoute.sureDtielsRouteName,
                      arguments: filterSure[index],
                    );
                  },
                  child: SureList(index: filterSure[index]),
                );
              },
              separatorBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: height * 0.02),
                  child: Divider(
                    thickness: 2,
                    color: AppColor.whiteColor,
                    indent: width * 0.1,
                    endIndent: width * 0.1,
                  ),
                );
              },
              itemCount: filterSure.length,
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder borderDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.goldColor),
    );
  }

  void searchBySureName(String text) {
    if (text.isEmpty) {
      setState(() {
        filterSure = List.generate(114, (index) => index);
      });
      return;
    }

    List<int> searchResult = [];
    for (int i = 0; i < QuranData.surahNamesArabic.length; i++) {
      if (QuranData.surahNamesArabic[i].contains(text) ||
          QuranData.surahNamesEnglish[i].toLowerCase().contains(text.toLowerCase())) {
        searchResult.add(i);
      }
    }
    setState(() {
      filterSure = searchResult;
    });
  }

}
