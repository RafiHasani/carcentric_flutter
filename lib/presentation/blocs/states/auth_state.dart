import 'dart:io';

import 'package:carcentric/core/models/user_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:equatable/equatable.dart';

enum AuthState {
  idle,
  getOtpSuccess,
  gettingOtp,
  gettingOtpFaild,

  verifyingCodeSuccess,
  verifyingCode,
  verifyCodeFaild,

  loadingProfile,
  loadingProfileFaild,
  loadingProfileSuccess,

  // logout
  loggingOut,
  logOutFailed,
  logoutSuccess,

  // login
  loggingin,
  loginFailed,
  loginSuccess,

  // update profile
  updatingProfile,
  updatingFailed,
  updatingSuccess,

  // update profile photo
  uploadingProfilePhoto,
  uploadingProfilePhotoFailed,
  uploadingProfilePhotoSuccess,

  // register
  registering,
  registerFailed,
  registerSuccess,

  // change password
  updatingPassword,
  updatingPasswordFailed,
  updatingPasswordSuccess,
}

class AuthProviderState extends Equatable {
  final String? authToken;
  final UserModel? user;
  final bool isAuthenticated;
  final AuthState authState;
  final ErrorModel? errorMessage;
  final File? updateProfileImage;

  const AuthProviderState({
    this.authToken,
    this.user,
    this.isAuthenticated = false,
    this.authState = AuthState.idle,
    this.errorMessage,
    this.updateProfileImage,
  });

  const AuthProviderState.initial()
    : authState = AuthState.idle,
      isAuthenticated = false,
      user = null,
      authToken = null,
      errorMessage = null,
      updateProfileImage = null;

  AuthProviderState copyWith({
    String? authToken,
    UserModel? user,
    bool? isAuthenticated,
    AuthState? authState,
    ErrorModel? errorMessage,
    File? updateProfileImage,
  }) {
    return AuthProviderState(
      authToken: authToken ?? this.authToken,
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      authState: authState ?? this.authState,
      errorMessage: errorMessage ?? this.errorMessage,
      updateProfileImage: updateProfileImage ?? this.updateProfileImage,
    );
  }

  @override
  List<Object?> get props => [
    isAuthenticated,
    user,
    authState,
    errorMessage,
    authToken,
    updateProfileImage,
  ];
}
