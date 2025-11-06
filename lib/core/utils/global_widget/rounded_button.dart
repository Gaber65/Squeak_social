import 'package:flutter/material.dart';
import '../style/color_manager.dart';
import 'package:squeak_social/core/utils/style/styles.dart';
import '../style/values_manager.dart';
class RoundedButton extends StatelessWidget {
  const RoundedButton({
    Key? key,
    required this.title,
  }) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(AppSize.s12),
      child: Container(
        width: size.width * 0.8,
        height: AppSize.s40+5,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.s12),
          color: ColorManager.kPrimaryColor,
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: FontStyle().textStyle(
            color: ColorManager.sWhite,
            fontSize: AppSize.s16,
          ),
        ),
      ),
    );
  }
}
