import 'dart:async';
import 'package:get/get.dart';

/// Container de DI híbrido que combina o conceito personalizado com GetX
class GetxDiContainer {
  GetxDiContainer()
      : _instances = {},
        _factories = {},
        _getxControllers = {};

  final Map<Type, dynamic> _instances;
  final Map<Type, Function> _factories;
  final Map<Type, GetxController> _getxControllers;

  /// Registra uma instância singleton
  void add<T>(T instance) {
    _instances[T] = instance;

    // Se for um GetxController, também registra no GetX
    if (instance is GetxController) {
      Get.put<T>(instance, permanent: true);
      _getxControllers[T] = instance;
    }
  }

  /// Registra uma factory (lazy loading)
  void addFactory<T>(T Function() factory) {
    _factories[T] = factory;
  }

  /// Registra um Controller do GetX com lazy loading
  void addController<T extends GetxController>(T Function() factory) {
    Get.lazyPut<T>(factory);
    _factories[T] = factory;
  }

  /// Registra um Controller do GetX como singleton
  void putController<T extends GetxController>(T controller) {
    Get.put<T>(controller, permanent: true);
    _getxControllers[T] = controller;
    _instances[T] = controller;
  }

  /// Recupera uma dependência
  T get<T>() {
    // Primeiro verifica se é um GetxController registrado no GetX
    if (Get.isRegistered<T>()) {
      return Get.find<T>();
    }

    // Depois verifica nas instâncias locais
    if (_instances.containsKey(T)) {
      return _instances[T] as T;
    }

    // Por último verifica nas factories
    if (_factories.containsKey(T)) {
      final instance = _factories[T]!() as T;

      // Se for um controller, registra no GetX também
      if (instance is GetxController) {
        Get.put<T>(instance, permanent: true);
        _getxControllers[T] = instance;
      }

      return instance;
    }

    throw Exception('Serviço $T não encontrado no container');
  }

  /// Verifica se uma dependência está registrada
  bool isRegistered<T>() {
    return Get.isRegistered<T>() || _instances.containsKey(T) || _factories.containsKey(T);
  }

  /// Remove uma dependência
  void remove<T>() {
    _instances.remove(T);
    _factories.remove(T);

    if (_getxControllers.containsKey(T)) {
      _getxControllers.remove(T);
    }

    if (Get.isRegistered<T>()) {
      Get.delete<T>();
    }
  }

  /// Limpa todas as dependências
  Future<void> dispose() async {
    // Dispose das instâncias que implementam Disposable
    for (final instance in _instances.values) {
      if (instance is Disposable) {
        await instance.dispose();
      }
    }

    // Dispose dos controllers GetX
    for (final controller in _getxControllers.values) {
      controller.dispose();
    }

    _instances.clear();
    _factories.clear();
    _getxControllers.clear();

    // Limpa as dependências do GetX
    Get.reset();
  }

  /// Redefine todas as dependências (útil para testes)
  Future<void> reset() async {
    await dispose();
  }
}

/// Interface para objetos que precisam de dispose personalizado
abstract class Disposable {
  FutureOr<void> dispose();
}
