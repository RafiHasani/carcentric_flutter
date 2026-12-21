import 'dart:convert';
import 'dart:io';

import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/models/user_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/repositories/auth_repo.dart';
import 'package:carcentric/presentation/blocs/states/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

class AuthCubit extends Cubit<AuthProviderState> {
  final AuthRepo repo;
  final SharedPreferences prefs;

  AuthCubit({required this.repo, required this.prefs})
    : super(const AuthProviderState.initial());

  // ---------------------------------------------------------------------------
  // Logout
  // ---------------------------------------------------------------------------
  Future<void> logout() async {
    emit(state.copyWith(authState: AuthState.loggingOut));
    await logoutStateUpdate();
  }

  Future<void> logoutStateUpdate() async {
    Appconfig().user = null;
    Appconfig().token = null;

    final keys = prefs.getKeys();
    if (keys.isNotEmpty) {
      for (final key in keys) {
        if (key != Constants.appLanguage) {
          await prefs.remove(key);
        }
      }
    }
    emit(
      state.copyWith(
        authState: AuthState.logoutSuccess,
        isAuthenticated: false,
        user: null,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Register
  // ---------------------------------------------------------------------------
  Future<void> register({
    required String name,
    required String username,
    required String password,
    required String role,
  }) async {
    emit(state.copyWith(authState: AuthState.registering));

    try {
      final response = await repo.register(
        name: name,
        username: username,
        password: password,
        role: role,
      );

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              authState: AuthState.registerFailed,
            ),
          );
        },
        (response) async {
          Appconfig().user = response.user;

          await storeToLocal(
            user: response.user!,
            token: response.user?.accessToken ?? '',
          );
          emit(
            state.copyWith(
              authState: AuthState.registerSuccess,
              user: Appconfig().user,
              authToken: Appconfig().token,
              isAuthenticated: true,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(error: e.toString(), statusCode: 400),
          authState: AuthState.registerFailed,
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Login
  // ---------------------------------------------------------------------------
  Future<void> login(String username, String password) async {
    try {
      emit(state.copyWith(authState: AuthState.loggingin));

      final response = await repo.login({
        "username": username,
        "password": password,
      });

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              authState: AuthState.loginFailed,
            ),
          );
        },
        (response) async {
          Appconfig().user = response.user;
          Appconfig().token = response.user?.accessToken;

          await storeToLocal(
            user: response.user!,
            token: response.user?.accessToken ?? '',
          );
          emit(
            state.copyWith(
              authState: AuthState.loginSuccess,
              user: Appconfig().user,
              authToken: Appconfig().token,
              isAuthenticated: true,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(
            error: 'Something went wrong',
            statusCode: 400,
          ),
          authState: AuthState.loginFailed,
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Local storage helpers
  // ---------------------------------------------------------------------------
  Future<void> storeToLocal({
    required UserModel user,
    required String token,
  }) async {
    await storeAuthinLocalStorage(token, user);
  }

  Future<void> changeStateToAuth({
    required UserModel user,
    required String token,
  }) async {
    await storeAuthinLocalStorage(token, user);
    Appconfig().user = user;
    Appconfig().token = token;
    emit(
      state.copyWith(
        user: Appconfig().user,
        authToken: Appconfig().token,
        isAuthenticated: true,
      ),
    );
  }

  Future<void> storeAuthinLocalStorage(String authToken, UserModel user) async {
    await prefs.setString(Constants.authToken, authToken);

    final userMap = user.toJson();
    final userJson = jsonEncode(userMap);
    await prefs.setString(Constants.user, userJson);
  }

  void getAuthFromLocalStorage() {
    final token = prefs.getString(Constants.authToken);
    final json = prefs.getString(Constants.user);
    final appLang = prefs.getString(Constants.appLanguage);
    Appconfig().appLang = appLang;

    if (json != null && token != null) {
      final userMap = jsonDecode(json);
      final user = UserModel.fromJson(userMap);

      Appconfig().user = user;
      Appconfig().token = token;
    }
  }

  // ---------------------------------------------------------------------------
  // Profile
  // ---------------------------------------------------------------------------
  Future<void> updateProfilePhoto() async {
    emit(state.copyWith(authState: AuthState.uploadingProfilePhoto));

    final image = await changeProfilePhoto();

    if (image == null) return;
    final filename = p.basename(image.path);

    final uploadImage = FileUploadModel(
      fileName: filename,
      fileKey: filename,
      uploadUrl: image.path,
    );

    final response = await repo.updateProfilePhoto(uploadImage);

    response.fold(
      (error) {
        emit(
          state.copyWith(
            errorMessage: error,
            authState: AuthState.uploadingProfilePhotoFailed,
          ),
        );
      },
      (response) async {
        final token = Appconfig().token;
        await storeToLocal(user: response.user!, token: token!);
        emit(
          state.copyWith(
            authState: AuthState.uploadingProfilePhotoSuccess,
            user: response.user,
          ),
        );
      },
    );
  }

  Future<void> updateProfile(Map<String, Object?> body) async {
    try {
      emit(state.copyWith(authState: AuthState.updatingProfile));

      final response = await repo.updateProfile(body);

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              authState: AuthState.updatingFailed,
            ),
          );
        },
        (response) async {
          await storeToLocal(user: response.user!, token: Appconfig().token!);

          emit(
            state.copyWith(
              authState: AuthState.updatingSuccess,
              user: response.user,
              authToken: Appconfig().token,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(
            error: 'Something went wrong',
            statusCode: 400,
          ),
          authState: AuthState.updatingFailed,
        ),
      );
    }
  }

  Future<File?> changeProfilePhoto() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      final length = await image.length();
      if (length > (1024 * 1024)) {
        emit(
          state.copyWith(
            errorMessage: ErrorModel(
              error: 'Maximum image size should be 1MB',
              statusCode: 400,
            ),
            authState: AuthState.updatingFailed,
          ),
        );
        return null;
      }

      final File file = File(image.path);
      emit(state.copyWith(updateProfileImage: file));
      return file;
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Change password
  // ---------------------------------------------------------------------------
  Future<void> changePassword(Map<String, Object?> body) async {
    try {
      emit(state.copyWith(authState: AuthState.updatingPassword));

      final response = await repo.changePassword(body);

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              authState: AuthState.updatingPasswordFailed,
            ),
          );
        },
        (response) {
          emit(state.copyWith(authState: AuthState.updatingPasswordSuccess));
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(
            error: 'Something went wrong',
            statusCode: 400,
          ),
          authState: AuthState.updatingPasswordFailed,
        ),
      );
    }
  }
}
