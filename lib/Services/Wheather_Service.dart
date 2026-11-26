import 'package:auth/Models/Wheather_Model.dart';
import 'package:dio/dio.dart';

class WheatherService {
  static Dio dio = Dio();

  static Future<WheatherModel> getcountry() async {
    Response response = await dio.get(
      "https://iats.runasp.net/api/Country/GetCountries",
    );
    return WheatherModel.fromjson(response.data);
  }
}
