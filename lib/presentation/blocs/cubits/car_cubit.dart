import 'dart:async';

import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:carcentric/presentation/blocs/states/car_state.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CarCubit extends Cubit<CarState> {
  final CarRepo repo;

  CarCubit({required this.repo}) : super(CarState.initial());

  Future<void> pickCarImages() async {
    final images = await ImagePicker().pickMultiImage();

    if (images.isEmpty) return;

    final oldImages = [...state.carImageList];
    final existingHashes = <String>{};

    for (final image in oldImages) {
      final bytes = await image.file!.readAsBytes();
      existingHashes.add(sha256.convert(bytes).toString());
    }

    for (final image in images) {
      final bytes = await image.readAsBytes();
      final hash = sha256.convert(bytes).toString();

      if (existingHashes.add(hash)) {
        final key = Appconfig().getImageKey();
        oldImages.add(
          FileUploadModel(
            fileName: image.name,
            fileKey: key,
            file: image,
            uploadUrl: '',
          ),
        );
      }
    }

    emit(state.copyWith(carImageList: oldImages));
  }

  Future<void> gettingUploadUrls(List<FileUploadModel> carImageList) async {
    emit(state.copyWith(apiCallStatus: CarApiState.gettingUploadUrl));
    try {
      final response = await repo.getUploadUrl(carImageList: carImageList);

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              apiCallStatus: CarApiState.gettingUploadUrlFailed,
            ),
          );
        },
        (response) {
          emit(
            state.copyWith(
              getFileUploadUrlResponseModel: response,
              apiCallStatus: CarApiState.gettingUploadUrlSuccess,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          apiCallStatus: CarApiState.gettingUploadUrlFailed,
          errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
        ),
      );
    }
  }

  final StreamController<Map<String, double>> _uploadProgressController =
      StreamController<Map<String, double>>.broadcast();

  Stream<Map<String, double>> get uploadProgressStream =>
      _uploadProgressController.stream;

  Future<void> uploadCarImages() async {
    emit(state.copyWith(apiCallStatus: CarApiState.uploadingImages));

    final carImageFiles = state.carImageList;
    final imageListToUpload = state.getFileUploadUrlResponseModel?.data ?? [];
    final imageUploaded = state.imagesUploaded ?? [];

    final filesForUpload = carImageFiles
        .where((item) => !imageUploaded.contains(item.fileKey))
        .toList();

    try {
      final response = await repo.uploadImages(
        carImageList: filesForUpload,
        carImageListUrl: imageListToUpload,
        onProgress: (String id, int sent, int total) {
          if (total <= 0) return;

          final progress = sent / total;

          emit(
            state.copyWith(
              imageProgress: {...state.imageProgress, id: progress},
            ),
          );
        },
      );

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              apiCallStatus: CarApiState.uploadingImagesFailed,
            ),
          );
        },
        (response) {
          emit(
            state.copyWith(
              imagesUploaded: response,
              apiCallStatus: CarApiState.uploadingImagesSuccess,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          apiCallStatus: CarApiState.uploadingImagesFailed,
          errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _uploadProgressController.close();
    return super.close();
  }
}
