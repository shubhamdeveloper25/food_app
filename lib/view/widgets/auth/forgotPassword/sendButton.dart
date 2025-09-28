import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../routes/routes.dart';

class SendButton extends StatelessWidget {
  const SendButton({
    Key? key,
    this.icon,
    this.press,
  }) : super(key: key);

  final String? icon;
  final VoidCallback? press;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shadowColor: Colors.white,
          side: BorderSide.none,
          backgroundColor: Theme.of(context).colorScheme.primary, // <-- FIXED
          minimumSize: Size(337.w, 40.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
        ),
        onPressed: press,
        child: Text(
          icon ?? "",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary, // text color on button
          ),
        ),
      ),
    );
  }
}
