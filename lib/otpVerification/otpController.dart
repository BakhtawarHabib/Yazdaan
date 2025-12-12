import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yazdaan/bottomBarScreen/bottomBarScreen.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/shared_ref.dart';
import 'package:yazdaan/services/apiServices.dart';
import 'package:yazdaan/services/apiUrls.dart';

class OtpController extends GetxController {
  Future<void> otpVerifyAPI(
    BuildContext context,
    String uid,
    String password,
    String otp,
  ) async {
    Map<String, String> body = {"uid": uid, "password": password, "otp": otp};
    await ApiServices.postMethod(
          feedUrl: ApiUrls.otpVerify,
          fields: body,
          context: context,
        )
        .then((res) async {
          if (res == null) return;
          dynamic data = jsonDecode(res);
          log(data.toString());
          saveUserData(
            data["token"].toString(),
            data["user"]["name"].toString(),
          );
          Get.offAll(
            () => CustomBottomBarScreen(),
            transition: Transition.rightToLeft,
            duration: const Duration(milliseconds: 600),
          );
          update();
        })
        .onError((error, stackTrace) {
          logger.e('Error => $error');
          logger.e('StackTrace => $stackTrace');
        });
  }
}
