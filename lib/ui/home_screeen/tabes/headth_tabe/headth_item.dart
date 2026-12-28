import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/models/headth_date.dart';
import 'package:islami_app/utils/app_color.dart';

class HeadthItem extends StatefulWidget {
  const HeadthItem({super.key, required this.index});
  final int index;

  @override
  State<HeadthItem> createState() => _HeadthItemState();
}

class _HeadthItemState extends State<HeadthItem> {
  HeadthDate? headth;

  @override
  void initState() {
    super.initState();
    loadHeadthFile();
  }

  @override
  Widget build(BuildContext context) {
    return headth == null
        ? Center(
      child: CircularProgressIndicator(color: AppColor.goldColor),
    )
        : SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Center(
                  child: Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.blackColor,
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      color: AppColor.goldColor,
                      image: const DecorationImage(

                        image: AssetImage(
                          "assets/images/HadithCardBackGround 1.png",
                        ),
                        fit: BoxFit.fill,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 30,
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                headth?.titel ?? "",
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.blackColor,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                headth?.contint ?? "",
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.7,
                                  color: AppColor.blackColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Image.asset("assets/images/Mosque-02 2.png")
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 6,
                left: 6,
                child: Image.asset(
                  "assets/images/left.png",
                  width: 66,
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Transform.flip(
                  flipX: true,
                  child: Image.asset(
                    "assets/images/left.png",
                    width: 66,
                  ),
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }

  Future<void> loadHeadthFile() async {
    try {
      String headthContint = await rootBundle
          .loadString("assets/feiles/hadith/h${widget.index}.tex");

      int firstLineBreak = headthContint.indexOf("\n");
      String titel = headthContint.substring(0, firstLineBreak);
      String contint = headthContint.substring(firstLineBreak + 1);

      setState(() {
        headth = HeadthDate(contint: contint, titel: titel);
      });
    } catch (e) {
      // ignore: avoid_print
      print("Error loading hadith file: $e");
    }
  }
}