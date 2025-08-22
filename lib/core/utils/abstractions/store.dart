import 'package:get/get.dart';

class AppStore extends GetxController {
  final RxnString _errorMessage = RxnString();

  String? get errorMessage => _errorMessage.value;
  RxnString get errorMessageStream => _errorMessage;

  void setError(String? message) {
    _errorMessage.value = message;
  }

  void clearError() {
    _errorMessage.value = null;
  }

  @override
  void onClose() {
    _errorMessage.close();
    super.onClose();
  }
}
