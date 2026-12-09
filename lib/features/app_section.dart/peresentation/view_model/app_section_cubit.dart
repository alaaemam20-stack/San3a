import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_section_state.dart';

class AppSectionCubit extends Cubit<AppSectionState> {
  static const int tabCount = 4;

  AppSectionCubit() : super(const AppSectionState());

  void changeTab(int index) {
    if (index < 0 || index >= tabCount || index == state.currentIndex) return;
    emit(AppSectionState(currentIndex: index));
  }
}