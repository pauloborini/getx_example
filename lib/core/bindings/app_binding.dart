import 'package:get/get.dart';
import 'package:motels/shared/api/api_client.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(
      ApiClient(),
      permanent: true,
    );
  }
}
