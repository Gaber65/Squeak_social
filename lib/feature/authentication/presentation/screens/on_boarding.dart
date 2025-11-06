import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import 'package:squeak_social/core/utils/style/color_manager.dart';
import 'package:squeak_social/core/utils/style/values_manager.dart';

import '../components/splash_bottom.dart';
import '../controller/splash_cubit/splash_cubit.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return SplashCubit()..initState(this);
      },
      child: BlocConsumer<SplashCubit, SplashState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          var cubit = SplashCubit.get(context);
          return Scaffold(
            backgroundColor:ColorManager.kPrimaryColor,
            body: Stack(
              children: [
                // White Container top half
                AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  height: cubit.copAnimated
                      ? cubit.screenHeight(context) / 1.9
                      : cubit.screenHeight(context),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(
                        cubit.copAnimated ? 40.0 : 0.0,
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Visibility(
                        visible: !cubit.copAnimated,
                        child: Lottie.asset(
                          'assets/json/coffeesplash.json',
                          controller: cubit.splashController!,
                          onLoaded: (composition) {
                            cubit.splashController!
                              ..duration = composition.duration
                              ..forward();
                          },
                        ),
                      ),
                      Visibility(
                        visible: cubit.copAnimated,
                        child: Lottie.asset(
                          'assets/json/cute-cat-works.json',
                          animate: true,
                          repeat: true,
                          height: AppSize.s300,
                          fit: BoxFit.contain,
                          width: double.infinity,
                        ),
                      ),
                      Center(
                        child: AnimatedOpacity(
                          opacity: cubit.animateCafeText ? 1 : 0,
                          duration: const Duration(seconds: 1),
                          child: const Text(
                            'SQueak',
                            style: TextStyle(
                              fontSize: AppSize.s50,
                              color: ColorManager.kPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Text bottom part
                Visibility(
                  visible: cubit.copAnimated,
                  child: const BottomPart(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

