import 'package:auth/Models/Wheather_Model.dart';
import 'package:auth/Services/Wheather_Service.dart';
import 'package:flutter/material.dart';

class WheatherProvider extends ChangeNotifier {
  WheatherModel? wheatherModel;

  Future<void> getwheaterprovider() async {
    wheatherModel = await WheatherService.getcountry();
    notifyListeners();
  }
}
