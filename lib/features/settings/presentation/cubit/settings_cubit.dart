import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void setName(String value) {
    final name = value.trim();
    if (name.isEmpty) return;
    emit(state.copyWith(name: name));
  }

  void setNotifications(bool enabled) {
    emit(state.copyWith(notifications: enabled));
  }

  void setSounds(bool enabled) {
    emit(state.copyWith(sounds: enabled));
  }
}
