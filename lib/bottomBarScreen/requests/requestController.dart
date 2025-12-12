import 'dart:convert';
import 'package:get/get.dart';
import 'package:yazdaan/models/requestModel.dart';
import 'package:yazdaan/services/apiServices.dart';
import 'package:yazdaan/services/apiUrls.dart';

class RequestController extends GetxController {
  bool isLoading = false;
  RequestModel? requestData;

  Future<void> fetchRequestData() async {
    try {
      isLoading = true;
      update();

      final response = await ApiServices.getMethod(
        feedUrl: ApiUrls.requests,
        useToken: true,
      );

      if (response != null) {
        final decoded = jsonDecode(response);

        requestData = RequestModel.fromJson(decoded);
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }
}
