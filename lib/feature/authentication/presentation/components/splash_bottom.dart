import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:squeak_social/core/utils/style/styles.dart';
import 'package:squeak_social/core/utils/style/values_manager.dart';

import '../../../../core/service/service_locator.dart';
import '../screens/login.dart';

class BottomPart extends StatelessWidget {
  const BottomPart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Share Happy Moments',
              style: FontStyle().textStyle(
                fontSize: FontSize.s20 + 7,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSize.s30),
            Text(
              'Discover a new world full of adventures',
              style: TextStyle(
                fontSize: FontSize.s15,
                color: Colors.white.withOpacity(0.8),
                height: 1.5,
              ),
            ),
            const SizedBox(height: AppSize.s50),
            Align(
              alignment: Alignment.centerRight,
              child: MaterialButton(
                onPressed: () {
                  sl<SharedPreferences>().setBool('splashCache', true).then(
                    (value) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const LoginScreen();
                          },
                        ),
                        (route) {
                          return false;
                        },
                      );
                    },
                  );
                },
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
                child: Container(
                  height: AppSize.s80 + 5,
                  width: AppSize.s80 + 5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.0),
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    size: AppSize.s50,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: AppSize.s50,
            ),
          ],
        ),
      ),
    );
  }
}
