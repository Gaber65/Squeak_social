import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  static SplashCubit get(context) {
    return BlocProvider.of(context);
  }

  AnimationController? splashController;
  bool copAnimated = false;
  bool animateCafeText = false;

  double screenHeight(context) {
    return MediaQuery.of(context).size.height;
  }

  Future<void> initState(tickerProvider) async {
    splashController = AnimationController(vsync: tickerProvider);
    splashController!.addListener(
      () {
        if (splashController!.value > 0.7) {
          splashController!.stop();
          copAnimated = true;
          emit(SplashController1());
          Future.delayed(
            const Duration(seconds: 1),
            () {
              animateCafeText = true;
              emit(SplashController2());
            },
          );
        }
      },
    );
  }
}
