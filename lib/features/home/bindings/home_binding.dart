import 'package:get/get.dart';
import 'package:motels/features/home/datasource/home_datasource.dart';
import 'package:motels/features/home/repository/home_repository.dart';
import 'package:motels/features/home/store/home_store.dart';
import 'package:motels/shared/api/api_client.dart';

/// Binding específico para o módulo Home
/// Registra dependências específicas da tela Home
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Registra o datasource
    Get.lazyPut<IHomeDatasource>(
      () => HomeDatasource(apiClient: Get.find<ApiClient>()),
    );

    // Registra o repository
    Get.lazyPut<IHomeRepository>(
      () => HomeRepository(homeDatasource: Get.find<IHomeDatasource>()),
    );

    // Registra o store/controller
    Get.lazyPut<HomeStore>(
      () => HomeStore(homeRepository: Get.find<IHomeRepository>()),
    );
  }
}
