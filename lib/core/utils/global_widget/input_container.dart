import 'package:flutter/material.dart';

import '../style/color_manager.dart';
import '../style/values_manager.dart';

class InputContainer extends StatelessWidget {
  const InputContainer({
    Key? key,
    required this.child,
  }) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      height: AppSize.s40+5,
      margin: const EdgeInsets.symmetric(vertical: AppSize.s10),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSize.s20,
        vertical: AppSize.s5,
      ),
      width: size.width * 0.8,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.s12),
          color: ColorManager.kPrimaryColor.withAlpha(50)),
      child: child,
    );
  }
}
