import 'package:imposter_who/shared/models/player_role.dart';

class Player {
  final String id;
  final String name;
  final PlayerRole? role;

  Player({
    required this.id,
    required this.name,
    this.role,
  });

  Player copyWith({
    String? id,
    String? name,
    PlayerRole? role,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Player &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          role == other.role;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ role.hashCode;
}
