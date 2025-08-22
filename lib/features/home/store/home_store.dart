import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:motels/core/database/filter_data.dart';
import 'package:motels/core/utils/abstractions/store.dart';
import 'package:motels/features/home/domain/entities/motel_entity.dart';
import 'package:motels/features/home/repository/home_repository.dart';

class HomeStore extends AppStore {
  final IHomeRepository _homeRepository;

  HomeStore({required IHomeRepository homeRepository}) : _homeRepository = homeRepository;

  final List<String> itemsFilter = FilterDatabase.itemsFilter;
  final RxList<String> favoriteTempList = <String>[].obs;
  final PageController pageController = PageController();

  final RxInt _selectedIndex = 0.obs;
  final RxString _selectedCity = 'São Paulo'.toLowerCase().obs;
  final RxList<String> _selectedFilter = <String>[].obs;
  final RxBool screenLoaded = false.obs;
  final RxList<MotelEntity> _motelList = <MotelEntity>[].obs;
  final RxString _selectedFinalDate = '11 fev'.obs;
  final RxString _selectedInitialDate = '10 fev'.obs;

  List<MotelEntity> get motelList => _motelList;
  List<String> get selectedFilter => _selectedFilter;
  int get selectedIndex => _selectedIndex.value;
  String get selectedInitialDate => _selectedInitialDate.value;
  String get selectedFinalDate => _selectedFinalDate.value;
  String get selectedCity => _selectedCity.value;

  Future<void> setupConfigs() async {
    await _refreshData();
  }

  Future<void> _refreshData() async {
    screenLoaded.value = false;
    _motelList.clear();

    final result = await _homeRepository.getMotels(
      page: 1,
      latitude: -23.5505,
      longitude: -46.6333,
    );

    result.when((error) {
      screenLoaded.value = true;
      setError(error.message);
    }, (motels) {
      clearError();
      _motelList.addAll(motels);
      screenLoaded.value = true;
    });
  }

  void toggleTempFavorite(String motelName) {
    if (favoriteTempList.contains(motelName)) {
      favoriteTempList.remove(motelName);
    } else {
      favoriteTempList.add(motelName);
    }
  }

  void setSelectedIndex(int index) {
    _selectedIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void toggleFilter(String filter) {
    if (_selectedFilter.contains(filter)) {
      _selectedFilter.remove(filter);
    } else {
      _selectedFilter.add(filter);
    }
  }

  void clearFilters() {
    _selectedFilter.clear();
  }

  set selectedCity(String value) {
    _selectedCity.value = value;
  }

  set selectedInitialDate(String value) {
    _selectedInitialDate.value = value;
  }

  set selectedFinalDate(String value) {
    _selectedFinalDate.value = value;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
