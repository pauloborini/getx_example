import 'package:motels/core/utils/di/getx_di_container.dart';
import 'package:motels/shared/api/api_client.dart';

/// Exemplo de configuração avançada do DI Container híbrido
class DiConfig {
  DiConfig._();

  /// Configura dependências globais da aplicação
  static GetxDiContainer createGlobalContainer() {
    final container = GetxDiContainer();

    // Serviços globais como singleton
    container.add<ApiClient>(ApiClient());

    // Adicione outros serviços globais aqui conforme necessário
    // container.add<AuthService>(AuthService());
    // container.add<StorageService>(StorageService());

    return container;
  }

  /// Exemplo de configuração de container para um módulo específico
  static GetxDiContainer createModuleContainer(GetxDiContainer parentContainer) {
    final container = GetxDiContainer();

    // Herda dependências do container pai
    // final apiClient = parentContainer.get<ApiClient>();

    // Registra dependências específicas do módulo
    // container.addFactory<SomeRepository>(() => SomeRepository(apiClient: apiClient));
    // container.addController<SomeController>(() => SomeController(repository: container.get<SomeRepository>()));

    return container;
  }

  /// Exemplo de configuração para testes
  static GetxDiContainer createTestContainer() {
    final container = GetxDiContainer();

    // Registra mocks para testes
    // container.add<ApiClient>(MockApiClient());
    // container.add<SomeRepository>(MockRepository());

    return container;
  }
}

/// Mixin para facilitar o uso de DI em Controllers
mixin DiMixin {
  /// Container de DI (deve ser inicializado pela classe que usa o mixin)
  GetxDiContainer? _container;

  /// Inicializa o container de DI
  void initDi(GetxDiContainer container) {
    _container = container;
  }

  /// Recupera uma dependência
  T dependency<T>() {
    if (_container == null) {
      throw Exception('Container de DI não foi inicializado. Chame initDi() primeiro.');
    }
    return _container!.get<T>();
  }

  /// Verifica se uma dependência está registrada
  bool hasDependency<T>() {
    return _container?.isRegistered<T>() ?? false;
  }
}
