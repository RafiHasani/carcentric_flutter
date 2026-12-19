import 'package:carcentric/data/car_repo_impl.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final singleUploadProvider =
    NotifierProvider.family<SingleUploadNotifier, UploadFileState, String>(
      SingleUploadNotifier.new,
    );

class SingleUploadNotifier extends Notifier<UploadFileState> {
  SingleUploadNotifier(this.uploadId);

  final String uploadId;

  late CarRepo carRepo;

  @override
  UploadFileState build() {
    carRepo = ref.read(carRepoImplProvider);

    return UploadFileState.initial(uploadId).copyWith();
  }

  Future<void> upload({
    required XFile file,
    required FileUrlModel uploadUrl,
  }) async {
    try {
      state = state.copyWith(status: .uploading, progress: 0.0);

      final response = await carRepo.uploadImage(
        carImage: file,
        carImageUrl: uploadUrl,
        onProgress: (String id, int sent, int total) {
          if (total > 0) {
            final progress = sent / total;
            print(progress);
            state = state.copyWith(progress: progress, status: .uploading);
          }
        },
      );

      response.fold(
        (error) {
          state = state.copyWith(status: .failed, error: error.error);
        },
        (res) {
          state = state.copyWith(status: .success, progress: 1.0);
        },
      );
    } catch (e) {
      state = state.copyWith(status: .failed, error: 'Something went wronge');
    }
  }
}

enum UploadStatus { initial, uploading, success, failed }

class UploadFileState extends Equatable {
  final String id;
  final double progress;
  final UploadStatus status;
  final String? error;

  const UploadFileState({
    required this.id,
    this.progress = 0.0,
    this.status = UploadStatus.initial,
    this.error,
  });

  factory UploadFileState.initial(String id) {
    return UploadFileState(id: id, progress: 0.0, status: UploadStatus.initial);
  }

  UploadFileState copyWith({
    double? progress,
    UploadStatus? status,
    String? error,
  }) {
    return UploadFileState(
      id: id,
      progress: progress ?? this.progress,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [id, progress, status, error];

  @override
  bool get stringify => true;
}
