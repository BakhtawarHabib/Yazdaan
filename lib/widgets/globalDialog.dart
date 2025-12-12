import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // For font size scaling, ensure you have this package installed

class GlobalDialog extends StatelessWidget {
  final String message;
  final String closeButtonText;
  final VoidCallback? onClose;

  const GlobalDialog({
    Key? key,
    this.message = "",
    this.closeButtonText = "Close",
    this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      content: Text(
        message.tr,
        style: TextStyle(fontSize: 16.sp, fontFamily: 'Inter'),
      ),
      actions: [
        CupertinoDialogAction(
          onPressed:
              onClose ??
              () {
                Get.back();
              },
          child: Text(
            closeButtonText.tr,
            style: TextStyle(fontSize: 14.sp, fontFamily: 'Inter'),
          ),
        ),
      ],
    );
  }
}
