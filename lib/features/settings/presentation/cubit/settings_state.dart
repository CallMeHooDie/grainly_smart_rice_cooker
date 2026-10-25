import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  const SettingsState({
    this.name = 'Hossein',
    this.notifications = true,
    this.sounds = true,
  });

  final String name;
  final bool notifications;
  final bool sounds;

  SettingsState copyWith({String? name, bool? notifications, bool? sounds}) {
    return SettingsState(
      name: name ?? this.name,
      notifications: notifications ?? this.notifications,
      sounds: sounds ?? this.sounds,
    );
  }

  @override
  List<Object?> get props => [name, notifications, sounds];
}
