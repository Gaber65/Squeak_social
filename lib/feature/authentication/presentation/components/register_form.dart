import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/global_widget/rounded_button.dart';
import '../../../../core/utils/global_widget/rounded_input.dart';
import '../../../../core/utils/global_widget/rounded_password_input.dart';



class RegisterForm extends StatelessWidget {
  const RegisterForm({
    Key? key,
    required this.isLogin,
    required this.animationDuration,
    required this.size,
    required this.defaultLoginSize,
  }) : super(key: key);

  final bool isLogin;
  final Duration animationDuration;
  final Size size;
  final double defaultLoginSize;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isLogin ? 0.0 : 1.0,
      duration: animationDuration * 5,
      child: Visibility(
        visible: !isLogin,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: size.width,
            height: defaultLoginSize,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const SizedBox(height: 10),

                   Text(
                    'Welcome',
                    style: GoogleFonts.ubuntu(
                      fontSize: 24
                    ),
                  ),


                  SvgPicture.asset('assets/images/register.svg'),

                  const SizedBox(height: 40),

                  const RoundedInput(icon: Icons.mail, hint: 'Email Address'),

                  const RoundedInput(icon: Icons.person, hint: 'Full Name'),

                  const RoundedInput(icon: Icons.call, hint: 'Phone Number'),

                  const RoundedPasswordInput(hint: 'Password'),
                  const RoundedPasswordInput(hint: 'Confirm Password'),

                  const SizedBox(height: 10),

                  const RoundedButton(title: 'SIGN UP'),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}