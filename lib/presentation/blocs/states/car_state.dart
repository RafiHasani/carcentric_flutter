import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:equatable/equatable.dart';

enum CarApiState {
  initial,

  // add car images to list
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

  // adding car
  addingCar,
  addingCarFailed,
  addingCarSuccess,
}

class CarState extends Equatable {
  final CarApiState apiCallStatus;
  final ErrorModel? errorMessage;
  final List<FileUploadModel> carImageList;
  final GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel;
  final List<String>? imagesUploaded;
  final Map<String, double> imageProgress;

  const CarState({
    required this.apiCallStatus,
    this.carImageList = const [],
    this.errorMessage,
    this.getFileUploadUrlResponseModel,
    this.imagesUploaded,
    this.imageProgress = const {},
  });

  factory CarState.initial() =>
      const CarState(apiCallStatus: CarApiState.initial);

  CarState copyWith({
    CarApiState? apiCallStatus,
    List<FileUploadModel>? carImageList,
    ErrorModel? errorMessage,
    GetFileUploadUrlResponseModel? getFileUploadUrlResponseModel,
    List<String>? imagesUploaded,
    Map<String, double>? imageProgress,
  }) {
    return CarState(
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
