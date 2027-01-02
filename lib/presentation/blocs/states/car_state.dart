import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_dto.dart';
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

  // delete car image
  deletingCarImage,
  deletingCarImageFailed,
  deletingCarImageSuccess,
}

class CarState extends Equatable {
  final CarApiState apiCallStatus;
  final ErrorModel? errorMessage;
  final List<FileUploadModel> carImageList;
  final List<FileUrlModel>? uploadUrls;
  final List<String> imagesUploaded;
  final Map<String, double> imageProgress;
  final String? deletingImageKey;
  final CarModel? car;
  final CreateCarDto? createCarDto;

  const CarState({
    required this.apiCallStatus,
    this.carImageList = const [],
    this.errorMessage,
    this.uploadUrls,
    this.imagesUploaded = const [],
    this.imageProgress = const {},
    this.car,
    this.deletingImageKey,
    this.createCarDto,
  });

  factory CarState.initial() =>
      const CarState(apiCallStatus: CarApiState.initial);

  CarState copyWith({
    CarApiState? apiCallStatus,
    List<FileUploadModel>? carImageList,
    ErrorModel? errorMessage,
    List<FileUrlModel>? uploadUrls,
    List<String>? imagesUploaded,
    Map<String, double>? imageProgress,
    CarModel? car,
    String? deletingImageKey,
    CreateCarDto? createCarDto,
  }) {
    return CarState(
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      carImageList: carImageList ?? this.carImageList,
      errorMessage: errorMessage ?? this.errorMessage,
      uploadUrls: uploadUrls ?? this.uploadUrls,
      imagesUploaded: imagesUploaded ?? this.imagesUploaded,
      imageProgress: imageProgress ?? this.imageProgress,
      car: car ?? this.car,
      deletingImageKey: deletingImageKey ?? this.deletingImageKey,
      createCarDto: createCarDto ?? this.createCarDto,
    );
  }

  @override
  List<Object?> get props => [
    apiCallStatus,
    errorMessage,
    carImageList,
    uploadUrls,
    imagesUploaded,
    imageProgress,
    car,
    deletingImageKey,
    createCarDto,
  ];
}
