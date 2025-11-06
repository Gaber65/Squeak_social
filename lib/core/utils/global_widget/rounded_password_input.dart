import 'package:flutter/material.dart';
import '../style/color_manager.dart';
import 'input_container.dart';
import 'package:squeak_social/core/utils/style/styles.dart';

class RoundedPasswordInput extends StatefulWidget {
  const RoundedPasswordInput({Key? key, required this.hint}) : super(key: key);

  final String hint;

  @override
  State<RoundedPasswordInput> createState() => _RoundedPasswordInputState();
}

class _RoundedPasswordInputState extends State<RoundedPasswordInput> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return InputContainer(
      child: TextField(
        cursorColor: ColorManager.kPrimaryColor,
        obscureText: true,
        decoration: InputDecoration(
          icon: const Icon(
            Icons.lock,
            color: ColorManager.kPrimaryColor,
          ),
          hintText: widget.hint,
          suffix: IconButton(
            onPressed: () {
              setState(() {
                obscureText = !obscureText;
              });
            },
            icon: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
            ),
          ),
          hintStyle: FontStyle().textStyle(),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
