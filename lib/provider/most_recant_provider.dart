
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/sheard_prefrence.dart';

class MostRecantProvider extends ChangeNotifier{
  List<int>mostRecentList=[];
  //todo//read Date
  Future<List<int>> ReadSureIndex()async{
    final SharedPreferences prefs=await SharedPreferences.getInstance();
    List<String>mostRecentListAsString=prefs.getStringList(SharedPreferenceKeys.mostRecently)??[];

    mostRecentList = mostRecentListAsString.map((element)=>int.parse(element)).toList();
   notifyListeners();
    return mostRecentList;

  }
}