import 'package:get/get.dart';

class BottomNavController extends GetxController {
  final RxInt currentIndex = 0.obs;
  final keyboardSize = RxDouble(0);
  final notReadMessages = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
