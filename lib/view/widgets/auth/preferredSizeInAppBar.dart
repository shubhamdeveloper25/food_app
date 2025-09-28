import 'package:flutter/material.dart';
import '../../../utils/theme.dart';

class PreferredSizeInAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PreferredSizeInAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBarPreferredSizeColor.withOpacity(0.8),
      height: preferredSize.height, // match preferredSize
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(4.0);
}
