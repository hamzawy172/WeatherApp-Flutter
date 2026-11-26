import 'package:auth/Models/Auth_Model.dart';
import 'package:dio/dio.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<AuthModel> register({
    required String Name,
    required String Email,
    required String PAssword,
    required String Phone,
  }) async {
    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
      data: {
        "name": Name,
        "email": Email,
        "phone": Phone,
        "password": PAssword,
      },
    );
    return AuthModel.fromjson(response.data);
  }

  static Future<AuthModel> login({
    required String Email,
    required String Password,
  }) async {
    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Login/CheckUser",
      data: {"email": Email, "password": Password},
    );
    return AuthModel.fromjson(response.data);
  }
}
