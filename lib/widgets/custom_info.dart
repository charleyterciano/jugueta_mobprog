import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final size = ScreenUtil().setSp(50);
    Widget leading;
    if (icon != null) {
      leading = SizedBox(width: size, height: size, child: icon);
    } else if (imageUrl != null) {
      leading = ClipOval(
        child: AppImage(path: imageUrl, width: size, height: size),
      );
    } else {
      leading = Icon(Icons.person, size: size);
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          leading,
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
