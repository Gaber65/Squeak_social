import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/dio.dart';
import '../network/end-points.dart';
import '../service/service_locator.dart';
import 'helper_model/helper_model.dart';
import 'package:http_parser/http_parser.dart';
import 'helper_model/refresh_model.dart';
part 'helper_state.dart';

class UploadPlace {
  int postImages = 1;
  int petsImages = 2;
  int uploads = 3;
  int usersImages = 4;
  int postVideos = 5;
  int commentImages = 6;
  int clinicImage = 7;
  int messageImage = 8;
  int messageRecord = 9;
}

class HelperCubit extends Cubit<HelperState> {
  HelperCubit() : super(HelperInitial());

  static HelperCubit get(context) => BlocProvider.of(context);

  HelperModel? modelImage;

  Future<void> getGlobalImage({
    required File file,
    required int uploadPlace,
  }) async {
    String fileName = file.path.split('/').last;
    String filePath = file.path;
    emit(ImageHelperLoading());
    await Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveDataWhenStatusError: true,
        baseUrl: '$baseApiUrl$version',
        headers: {
          'Authorization':
              'Bearer ${sl<SharedPreferences>().getString('refreshToken')}',
          // 'Content-Type': 'multipart/form-data'
        },
      ),
    ).post(
      imageHelperEndPoint,
      data: FormData.fromMap({
        "File": await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: new MediaType("image", "jpeg"), //add this
        ),
        'UploadPlace': '$uploadPlace'
      }),
      onReceiveProgress: (count, total) {
        print('$count , $total');
      },
    ).then((value) {
      modelImage = HelperModel.fromJson(value.data);
      emit(ImageHelperSuccess(HelperModel.fromJson(value.data)));
      print(modelImage!.data);
    }).catchError((onError) {
      print("******************$onError********************");
      emit(ImageHelperError());
    });
  }

  HelperModel? modelVideo;

  Future<void> getGlobalVideo({
    required File file,
    required int uploadPlace,
  }) async {
    String fileName = file.path.split('/').last;
    String filePath = file.path;
    emit(ImageHelperLoading());
     await Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveDataWhenStatusError: true,
        baseUrl: '$baseApiUrl$version',
        headers: {
          'Authorization':
              'Bearer ${sl<SharedPreferences>().getString('refreshToken')}',
          // 'Content-Type': 'multipart/form-data'
        },
      ),
    ).post(
      videoHelperEndPoint,
      data: FormData.fromMap({
        "File": await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: new MediaType("video", "mp4"), //add this
        ),
        'UploadPlace': '$uploadPlace'
      }),
      onReceiveProgress: (count, total) {
        print('$count , $total');
      },
    ).then((value) {
      modelVideo = HelperModel.fromJson(value.data);
      emit(ImageHelperSuccess(HelperModel.fromJson(value.data)));
      print(modelVideo!.data);
    }).catchError((onError) {
      print("******************$onError********************");
      emit(ImageHelperError());
    });
  }

  HelperModel? modelSound;

  Future<void> getGlobalSound({
    required File file,
    required int uploadPlace,
  }) async {
    String fileName = file.path.split('/').last;
    String filePath = file.path;
    emit(ImageHelperLoading());
     await Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveDataWhenStatusError: true,
        baseUrl: '$baseApiUrl$version',
        headers: {
          'Authorization':
              'Bearer ${sl<SharedPreferences>().getString('refreshToken')}',
          // 'Content-Type': 'multipart/form-data'
        },
      ),
    ).post(
      audioHelperEndPoint,
      data: FormData.fromMap({
        "File": await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: new MediaType("audio", "mp3"), //add this
        ),
        'UploadPlace': '$uploadPlace'
      }),
      onReceiveProgress: (count, total) {
        print('$count , $total');
      },
    ).then((value) {
      modelSound = HelperModel.fromJson(value.data);
      emit(ImageHelperSuccess(HelperModel.fromJson(value.data)));
      print(modelSound!.data);
    }).catchError((onError) {
      print("******************$onError********************");
      emit(ImageHelperError());
    });
  }

  Future<void> getRefreshToken(context) async {
    print('{**************************}');

    emit(GetRefreshTokenLoading());
    await DioFinalHelper.postData(
      method: '$version$loginEndPoint',
      data: {
        "emailOrUsername": sl<SharedPreferences>().getString('email'),
        "Password": sl<SharedPreferences>().get('password')
      },
    ).then(
      (value) {
        RefreshToken model = RefreshToken.fromJson(value.data);
        print(value.data);
        token == '';
        refreshToken = '';
        sl<SharedPreferences>().remove('token');
        sl<SharedPreferences>().remove('refreshToken');
        sl<SharedPreferences>().setString('token', model.data.token);
        sl<SharedPreferences>()
            .setString('refreshToken', model.data.refreshToken)
            .then(
          (value) {
            token = model.data.token;
            refreshToken = model.data.refreshToken;
            // Navigator.pushAndRemoveUntil(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => const LayoutScreen(),
            //   ),
            //   (route) => false,
            // );
          },
        );
        emit(GetRefreshTokenSuccess());
      },
    ).catchError(
      (onError) {
        emit(GetRefreshTokenError(onError.toString()));
        print(onError.toString());
      },
    );
  }

  Future<void> getUserToken(context) async {
    emit(GetUserRefreshTokenLoading());
   await DioFinalHelper.getData(
      method: '$version$getProfileEndPoint',
      token: "${sl<SharedPreferences>().getString('token')}",
    ).then((value) {
      // Navigator.pushAndRemoveUntil(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) {
      //       return const LayoutScreen();
      //     },
      //   ),
      //   (route) => false,
      // );
      print(value.data);
      emit(GetUserRefreshTokenSuccess());
    }).catchError((onError) {
      getRefreshToken(context);
      emit(GetUserRefreshTokenError(onError.toString()));
      print(onError.toString());
    });
  }
}
