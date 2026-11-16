import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/data/car_repo_impl.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final carProvider = NotifierProvider<CarProviderNotifier, CarProviderState>(
  CarProviderNotifier.new,
);

class CarProviderNotifier extends Notifier<CarProviderState> {
  late CarRepo carRepo;
  @override
  CarProviderState build() {
    carRepo = ref.read(carRepoImplProvider);
    return CarProviderState.initial();
  }

  Future<void> pickCarImages() async {
    final images = await ImagePicker().pickMultiImage();

    if (images.isEmpty) return;

    final oldImages = [...state.carImageList];
    final existingHashes = <String>{};

    for (final image in oldImages) {
      final bytes = await image.readAsBytes();
      existingHashes.add(sha256.convert(bytes).toString());
    }

    for (final image in images) {
      final bytes = await image.readAsBytes();
      final hash = sha256.convert(bytes).toString();

      if (existingHashes.add(hash)) {
        oldImages.add(image);
      }
    }

    state = state.copyWith(carImageList: oldImages);
  }

  Future<void> gettingUploadUrls(List<XFile> carImageList) async {
    state = state.copyWith(apiCallStatus: .gettingUploadUrl);
    try {
      final response = await carRepo.getUploadUrl(carImageList: carImageList);

      response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .gettingUploadUrlFailed,
          );
        },
        (response) async {
          state = state.copyWith(
            getFileUploadUrlResponseModel: response,
            apiCallStatus: .gettingUploadUrlSuccess,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        apiCallStatus: .gettingUploadUrlFailed,
        errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
      );
    }
  }

  Future<void> uploadCarImages() async {
    state = state.copyWith(apiCallStatus: .uploadingImages);
    final imageListToUpload = state.getFileUploadUrlResponseModel;
    // try {
    //   final response = await carRepo.getUploadUrl(carImageList: carImageList);

    //   response.fold(
    //     (error) {
    //       state = state.copyWith(
    //         errorMessage: error,
    //         apiCallStatus: .gettingUploadUrlFailed,
    //       );
    //     },
    //     (response) async {
    //       state = state.copyWith(
    //         getFileUploadUrlResponseModel: response,
    //         apiCallStatus: .gettingUploadUrlSuccess,
    //       );
    //     },
    //   );
    // } catch (e) {
    //   state = state.copyWith(
    //     apiCallStatus: .gettingUploadUrlFailed,
    //     errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
    //   );
    // }
  }
}

class CarProviderState {
  final CarApiState apiCallStatus;
  final ErrorModel? errorMessage;
  List<XFile> carImageList = [];
  GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel;

  CarProviderState({
    required this.apiCallStatus,
    List<XFile>? carImageList,
    ErrorModel? errorMessage,
    GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel,
  }) : carImageList = carImageList ?? [],
       errorMessage = null;

  CarProviderState.initial()
    : apiCallStatus = .initial,
      carImageList = [],
      getFileUploadUrlResponseModel = null,
      errorMessage = null;

  CarProviderState copyWith({
    CarApiState? apiCallStatus,
    List<XFile>? carImageList,
    ErrorModel? errorMessage,
    GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel,
  }) {
    return CarProviderState(
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      carImageList: carImageList ?? this.carImageList,
      errorMessage: errorMessage ?? this.errorMessage,
      getFileUploadUrlResponseModel:
          getFileUploadUrlResponseModel ?? this.getFileUploadUrlResponseModel,
    );
  }
}

enum CarApiState {
  initial,

  //add car images to list
  addingImage,
  addingImageFailed,
  addingImageSuccess,

  // get upload urls
  gettingUploadUrl,
  gettingUploadUrlFailed,
  gettingUploadUrlSuccess,

  // uploading images
  uploadingImages,
  uploadingImagesFailed,
  uploadingImagesSuccess,

  //adding car
  addingCar,
  addingCarFailed,
  addingCarSuccess,
}
