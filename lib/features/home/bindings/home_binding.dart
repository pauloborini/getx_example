import 'package:get/get.dart';
import 'package:motels/features/home/datasource/home_datasource.dart';
import 'package:motels/features/home/repository/home_repository.dart';
import 'package:motels/features/home/store/home_store.dart';
import 'package:motels/shared/api/api_client.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IHomeDatasource>(
      () => HomeDatasource(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );

    Get.lazyPut<IHomeRepository>(
      () => HomeRepository(homeDatasource: Get.find<IHomeDatasource>()),
      fenix: true,
    );

    Get.lazyPut<HomeStore>(
      () => HomeStore(homeRepository: Get.find<IHomeRepository>()),
      fenix: true,
    );
  }
}
