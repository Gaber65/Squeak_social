import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:squeak_social/core/utils/style/styles.dart';

import '../style/color_manager.dart';
import 'input_container.dart';

class RoundedInput extends StatelessWidget {
  const RoundedInput({super.key, required this.icon, required this.hint,});


  final IconData icon;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return InputContainer(
      child: TextField(
        cursorColor: ColorManager.kPrimaryColor,
        decoration: InputDecoration(
          icon: Icon(
            icon,
            color: ColorManager.kPrimaryColor,
          ),
          hintText: hint,
          hintStyle: FontStyle().textStyle(),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
