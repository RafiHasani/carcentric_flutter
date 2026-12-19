import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/data/car_repo_impl.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:crypto/crypto.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final carProvider = NotifierProvider<CarProviderNotifier, CarProviderState>(
  CarProviderNotifier.new,
  isAutoDispose: true,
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

    state = state.copyWith(carImageList: oldImages);
  }

  Future<void> gettingUploadUrls(List<FileUploadModel> carImageList) async {
    state = state.copyWith(apiCallStatus: .gettingUploadUrl);
    try {
      carImageList.map((item) {
        print('images keys before upload : ${item.fileKey}');
      });
      final response = await carRepo.getUploadUrl(carImageList: carImageList);

      response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .gettingUploadUrlFailed,
          );
        },
        (response) async {
          response.data?.map((item) {
            print('image keys List ${item.fileKey}');
          });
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
    final carImageFiles = state.carImageList;
    final imageListToUpload = state.getFileUploadUrlResponseModel?.data ?? [];

    final imageUploaded = state.imagesUploaded ?? [];

    final filesForUpload = carImageFiles
        .where((item) => !imageUploaded.contains(item.fileKey))
        .toList();

    try {
      filesForUpload.map((item) {
        print('images keys to upload : ${item.fileKey}');
      });
      final response = await carRepo.uploadImages(
        carImageList: filesForUpload,
        carImageListUrl: imageListToUpload,
        onProgress: (String id, int sent, int total) async {
          Map<String, double> images = state.imageProgress;

          if (total <= 0) return;

          final progress = (sent / total).toDouble();

          images[id] = progress;
          print(progress);

          state = state.copyWith(
            imageProgress: images,
            apiCallStatus: .uploadingImages,
          );
        },
      );

      response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .uploadingImagesFailed,
          );
        },
        (response) async {
          state = state.copyWith(
            imagesUploaded: response,
            apiCallStatus: .uploadingImagesSuccess,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        apiCallStatus: .uploadingImagesFailed,
        errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
      );
    }
  }
}

class CarProviderState extends Equatable {
  final CarApiState apiCallStatus;
  final ErrorModel? errorMessage;
  final List<FileUploadModel> carImageList;
  final GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel;
  final List<String>? imagesUploaded;
  final Map<String, double> imageProgress;

  CarProviderState({
    required this.apiCallStatus,
    List<FileUploadModel>? carImageList,
    ErrorModel? errorMessage,
    this.getFileUploadUrlResponseModel,
    List<String>? imagesUploaded,
    Map<String, double>? imageProgress,
  }) : carImageList = carImageList ?? [],
       imagesUploaded = null,
       errorMessage = null,
       imageProgress = imageProgress ?? {};

  CarProviderState.initial()
    : apiCallStatus = .initial,
      carImageList = [],
      getFileUploadUrlResponseModel = null,
      imagesUploaded = null,
      errorMessage = null,
      imageProgress = {};

  CarProviderState copyWith({
    CarApiState? apiCallStatus,
    List<FileUploadModel>? carImageList,
    ErrorModel? errorMessage,
    GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel,
    List<String>? imagesUploaded,
    Map<String, double>? imageProgress,
  }) {
    return CarProviderState(
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      carImageList: carImageList ?? this.carImageList,
      errorMessage: errorMessage ?? this.errorMessage,
      getFileUploadUrlResponseModel:
          getFileUploadUrlResponseModel ?? this.getFileUploadUrlResponseModel,
      imagesUploaded: imagesUploaded ?? this.imagesUploaded,
      imageProgress: imageProgress ?? this.imageProgress,
    );
  }

  @override
  List<Object?> get props => [
    apiCallStatus,
    errorMessage,
    carImageList,
    getFileUploadUrlResponseModel,
    imagesUploaded,
    imageProgress,
  ];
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
