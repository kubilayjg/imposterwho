class OnlinePlayer {
  final String id;
  final String name;
  final bool isReady;

  OnlinePlayer({required this.id, required this.name, this.isReady = false});

  factory OnlinePlayer.fromJson(Map<String, dynamic> json) {
    return OnlinePlayer(
      id: json['id'] as String,
      name: json['name'] as String,
      isReady: json['isReady'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'isReady': isReady};
  }

  OnlinePlayer copyWith({String? id, String? name, bool? isReady}) {
    return OnlinePlayer(
      id: id ?? this.id,
      name: name ?? this.name,
      isReady: isReady ?? this.isReady,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnlinePlayer &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
