import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:motels/core/utils/di/getx_di_container.dart';

class GetxDiProvider extends StatefulWidget {
  final GetxDiContainer container;
  final Widget child;

  const GetxDiProvider({
    super.key,
    required this.container,
    required this.child,
  });

  @override
  State<GetxDiProvider> createState() => _GetxDiProviderState();
}

class _GetxDiProviderState extends State<GetxDiProvider> {
  @override
  void dispose() {
    widget.container.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _GetxDiProviderScope(
      container: widget.container,
      child: widget.child,
    );
  }
}

class _GetxDiProviderScope extends InheritedWidget {
  final GetxDiContainer container;

  const _GetxDiProviderScope({
    required this.container,
    required super.child,
  });

  @override
  bool updateShouldNotify(_GetxDiProviderScope oldWidget) => false;

  static _GetxDiProviderScope? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_GetxDiProviderScope>();
  }
}

/// Extensions para facilitar o uso do container
extension GetxDiProviderExtension on BuildContext {
  /// Recupera uma dependência do container
  T di<T>() {
    final scope = _GetxDiProviderScope.of(this);
    if (scope == null) {
      // Fallback para o GetX se não houver scope
      if (Get.isRegistered<T>()) {
        return Get.find<T>();
      }
      throw Exception('GetxDiProvider não encontrado na árvore de widgets. '
          'Certifique-se de que o widget está envolvido por um GetxDiProvider e '
          'que você não está tentando acessá-lo durante initState(). '
          'Use didChangeDependencies() ou onInit() em vez disso.');
    }
    return scope.container.get<T>();
  }

  /// Recupera o container de DI
  GetxDiContainer get diContainer {
    final scope = _GetxDiProviderScope.of(this);
    if (scope == null) {
      throw Exception('GetxDiProvider não encontrado na árvore de widgets. '
          'Certifique-se de que o widget está envolvido por um GetxDiProvider e '
          'que você não está tentando acessá-lo durante initState(). '
          'Use didChangeDependencies() ou onInit() em vez disso.');
    }
    return scope.container;
  }

  /// Verifica se uma dependência está registrada
  bool isDiRegistered<T>() {
    final scope = _GetxDiProviderScope.of(this);
    if (scope == null) {
      return Get.isRegistered<T>();
    }
    return scope.container.isRegistered<T>();
  }
}
