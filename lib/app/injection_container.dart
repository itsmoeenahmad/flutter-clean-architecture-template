import 'package:get_it/get_it.dart';
import '../features/auth/auth_di.dart';
import '../core/providers/theme_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../core/services/network/network_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../core/services/image picker/image_picker_service.dart';
import 'package:cleanarchitecturetemplate/core/services/local%20storage/local_storage_service.dart';

final di = GetIt.instance;

Future<void> initializeDependencies() async {
  // Local Storage Service
  di.registerLazySingleton<LocalStorageService>(() => LocalStorageService());

  // Image Picker Service
  di.registerLazySingleton<ImagePickerService>(
    () => ImagePickerService(picker: ImagePicker()),
  );

  // Connectivity
  di.registerLazySingleton(() => Connectivity());

  // Network Service
  di.registerLazySingleton<NetworkService>(() => NetworkService(di()));

  // Theme Provider Registering
  di.registerLazySingleton(() => ThemeProvider());

  // Authentication Dependencies
  AuthDi().init();
}
