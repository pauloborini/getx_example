import 'package:get/get.dart';
import 'package:motels/shared/api/api_client.dart';

/// Binding principal da aplicação
/// Registra dependências globais que devem estar disponíveis em toda a app
class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Registra dependências globais como permanentes
    Get.put<ApiClient>(
      ApiClient(),
      permanent: true,
    );

    // Adicione outras dependências globais aqui se necessário
    // Get.put<AuthService>(AuthService(), permanent: true);
    // Get.put<StorageService>(StorageService(), permanent: true);
  }
}
