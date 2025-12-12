import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:yazdaan/models/userModel.dart';
import 'package:yazdaan/services/apiServices.dart';
import 'package:yazdaan/services/apiUrls.dart';

class AccountController extends GetxController {
  bool isLoading = false;
  UserModel? user;

  Future<void> fetchUserData(BuildContext context) async {
    try {
      isLoading = true;
      update();

      final response = await ApiServices.getMethod(
        feedUrl: ApiUrls.profile,
        useToken: true,
      );

      if (response != null) {
        final decoded = jsonDecode(response);

        user = UserModel.fromJson(decoded);
        update();
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }
}
