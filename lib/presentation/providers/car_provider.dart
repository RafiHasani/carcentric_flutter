import 'dart:collection';
import 'dart:io';

import 'package:carcentric/data/car_repo_impl.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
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

    // Hash previously selected images
    for (final image in oldImages) {
      final bytes = await image.readAsBytes();
      existingHashes.add(sha256.convert(bytes).toString());
    }

    // Check newly selected images
    for (final image in images) {
      final bytes = await image.readAsBytes();
      final hash = sha256.convert(bytes).toString();

      if (existingHashes.add(hash)) {
        oldImages.add(image);
      }
    }

    state = state.copyWith(carImageList: oldImages);
  }
}

class CarProviderState {
  final CarApiState apiCallStatus;

  List<XFile> carImageList = [];

  CarProviderState({required this.apiCallStatus, List<XFile>? carImageList})
    : carImageList = carImageList ?? [];

  CarProviderState.initial() : apiCallStatus = .initial, carImageList = [];

  CarProviderState copyWith({
    CarApiState? apiCallStatus,
    required List<XFile> carImageList,
  }) {
    return CarProviderState(
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      carImageList: carImageList,
    );
  }
}

enum CarApiState {
  initial,

  //add car images to list
  addingImage,
  addingImageFailed,
  addingImageSuccess,

  // uploading images
  uploadingImages,
  uploadingImagesFailed,
  uploadingImagesSuccess,

  //adding car
  addingCar,
  addingCarFailed,
  addingCarSuccess,
}
