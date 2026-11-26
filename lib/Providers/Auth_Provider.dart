import 'package:auth/Models/Auth_Model.dart';
import 'package:auth/Services/Auth_Service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<void> registerProvider({
    required String Name,
    required String Email,
    required String PAssword,
    required String Phone,
  }) async {
    authModel = await AuthService.register(
      Name: Name,
      Email: Email,
      PAssword: PAssword,
      Phone: Phone,
    );
    notifyListeners();
  }

  Future<void> loginProvider({
    required String Email,
    required String Password,
  }) async {
    authModel = await AuthService.login(Email: Email, Password: Password);
    notifyListeners();
  }
}
