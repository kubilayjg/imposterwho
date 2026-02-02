import 'package:imposter_who/shared/models/online_player.dart';

enum RoomStatus { waiting, playing, finished }

class OnlineRoomCategory {
  final String id;
  final String nameKey;
  final String emoji;
  final List<Map<String, String>> words;

  OnlineRoomCategory({
    required this.id,
    required this.nameKey,
    required this.emoji,
    required this.words,
  });

  factory OnlineRoomCategory.fromJson(Map<String, dynamic> json) {
    return OnlineRoomCategory(
      id: json['id'] as String,
      nameKey: json['nameKey'] as String,
      emoji: json['emoji'] as String,
      words:
          (json['words'] as List<dynamic>?)
              ?.map((w) => Map<String, String>.from(w as Map))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'nameKey': nameKey, 'emoji': emoji, 'words': words};
  }
}

class OnlineRoom {
  final String id;
  final String roomCode;
  final String hostId;
  final RoomStatus status;
  final List<OnlinePlayer> players;
  final OnlineRoomCategory? category;
  final String? secretWord;
  final List<String> liarIds;
  final int liarCount;
  final DateTime createdAt;
  final bool showingResults;

  OnlineRoom({
    required this.id,
    required this.roomCode,
    required this.hostId,
    required this.status,
    required this.players,
    this.category,
    this.secretWord,
    required this.liarIds,
    required this.liarCount,
    required this.createdAt,
    this.showingResults = false,
  });

  factory OnlineRoom.fromJson(Map<String, dynamic> json) {
    return OnlineRoom(
      id: json['id'] as String,
      roomCode: json['room_code'] as String,
      hostId: json['host_id'] as String,
      status: _parseStatus(json['status'] as String?),
      players:
          (json['players'] as List<dynamic>?)
              ?.map((p) => OnlinePlayer.fromJson(p as Map<String, dynamic>))
              .toList() ??
          [],
      category: json['category'] != null
          ? OnlineRoomCategory.fromJson(
              json['category'] as Map<String, dynamic>,
            )
          : null,
      secretWord: json['secret_word'] as String?,
      liarIds:
          (json['imposter_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      liarCount: (json['imposter_count'] as num?)?.toInt() ?? 1,
      createdAt: DateTime.parse(json['created_at'] as String),
      showingResults: json['showing_results'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'room_code': roomCode,
      'host_id': hostId,
      'status': status.name,
      'players': players.map((p) => p.toJson()).toList(),
      'category': category?.toJson(),
      'secret_word': secretWord,
      'imposter_ids': liarIds,
      'imposter_count': liarCount,
      'created_at': createdAt.toIso8601String(),
      'showing_results': showingResults,
    };
  }

  static RoomStatus _parseStatus(String? status) {
    switch (status) {
      case 'playing':
        return RoomStatus.playing;
      case 'finished':
        return RoomStatus.finished;
      default:
        return RoomStatus.waiting;
    }
  }

  bool get isHost => false;

  bool isPlayerHost(String playerId) => hostId == playerId;

  OnlinePlayer? getPlayer(String playerId) {
    try {
      return players.firstWhere((p) => p.id == playerId);
    } catch (_) {
      return null;
    }
  }

  bool isLiar(String playerId) => liarIds.contains(playerId);

  OnlineRoom copyWith({
    String? id,
    String? roomCode,
    String? hostId,
    RoomStatus? status,
    List<OnlinePlayer>? players,
    OnlineRoomCategory? category,
    String? secretWord,
    List<String>? liarIds,
    int? liarCount,
    DateTime? createdAt,
    bool? showingResults,
  }) {
    return OnlineRoom(
      id: id ?? this.id,
      roomCode: roomCode ?? this.roomCode,
      hostId: hostId ?? this.hostId,
      status: status ?? this.status,
      players: players ?? this.players,
      category: category ?? this.category,
      secretWord: secretWord ?? this.secretWord,
      liarIds: liarIds ?? this.liarIds,
      liarCount: liarCount ?? this.liarCount,
      createdAt: createdAt ?? this.createdAt,
      showingResults: showingResults ?? this.showingResults,
    );
  }
}
