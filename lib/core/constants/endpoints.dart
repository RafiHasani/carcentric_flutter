class Endpoints {
  static const String getCarBrands = '/brands';
  static const String getCars = '/cars';
  static const String getRecentlyAddedCars = '/cars/recent';
  static const String searchCar = '/cars/search';

  //Auth
  static const String login = '/auth/signin';
  static const String signup = '/auth/signup';
  static const String updateProfile = '/users/profile';
  static const String changePassword = '/user/profile';

  static const String uploadProfilePhoto = 'users/uploadprofile';

  static const String getUploadUrl = 'cars/getuploadurl';

  //Cars

  static const String addCar = '/cars/add';
  static const String deleteCarImage = 'cars/image';
}
