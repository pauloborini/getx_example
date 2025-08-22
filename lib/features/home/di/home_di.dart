import 'package:flutter/material.dart';
import 'package:motels/core/utils/di/getx_di_container.dart';
import 'package:motels/core/utils/di/getx_di_provider.dart';
import 'package:motels/features/home/datasource/home_datasource.dart';
import 'package:motels/features/home/repository/home_repository.dart';
import 'package:motels/features/home/store/home_store.dart';
import 'package:motels/features/home/view/home_page.dart';
import 'package:motels/shared/api/api_client.dart';

class HomeDI {
  HomeDI._();

  static GetxDiContainer _createContainer(BuildContext context) {
    final appContainer = context.diContainer;
    final container = GetxDiContainer();

    // Recupera ApiClient do container global
    final apiClient = appContainer.get<ApiClient>();

    // Registra dependências específicas do Home
    final homeDatasource = HomeDatasource(apiClient: apiClient);
    container.add<IHomeDatasource>(homeDatasource);

    final homeRepository = HomeRepository(homeDatasource: homeDatasource);
    container.add<IHomeRepository>(homeRepository);

    // Registra o HomeStore como Controller do GetX
    container.addController<HomeStore>(() => HomeStore(homeRepository: homeRepository));

    return container;
  }

  static Widget getPage(BuildContext context) {
    return GetxDiProvider(
      container: _createContainer(context),
      child: const HomePage(),
    );
  }
}
