import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:convex_flutter/convex_flutter.dart';
import 'package:imposter_who/shared/models/category.dart';
import 'package:imposter_who/shared/models/online_room.dart';

class RoomService {
  final ConvexClient _client;

  RoomService(this._client);

  String generateRoomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random.secure();
    return List.generate(6, (_) => chars[random.nextInt(chars.length)]).join();
  }

  Future<String> createRoom({
    required String hostId,
    required String hostName,
    required Category category,
    required int liarCount,
  }) async {
    final roomCode = generateRoomCode();

    final categoryJson = {
      'id': category.id,
      'nameKey': category.nameKey,
      'emoji': category.emoji,
      'words': category.words
          .map((w) => {'word': w.word, 'hint': w.hint})
          .toList(),
    };

    await _client.mutation(
      name: 'rooms:createRoom',
      args: {
        'roomCode': roomCode,
        'hostId': hostId,
        'hostName': hostName,
        'category': jsonEncode(categoryJson),
        'imposterCount': liarCount,
      },
    );

    return roomCode;
  }

  Future<OnlineRoom?> getRoom(String roomCode) async {
    final response = await _client
        .query('rooms:getRoom', {'roomCode': roomCode.toUpperCase()})
        .timeout(const Duration(seconds: 5));

    if (response == 'null') return null;

    final data = jsonDecode(response) as Map<String, dynamic>;
    return _mapConvexRoomToOnlineRoom(data);
  }

  Stream<OnlineRoom?> watchRoom(String roomCode) {
    SubscriptionHandle? subscription;
    final controller = StreamController<OnlineRoom?>.broadcast(
      onCancel: () {
        subscription?.cancel();
      },
    );

    _client
        .subscribe(
          name: 'rooms:getRoom',
          args: {'roomCode': roomCode.toUpperCase()},
          onUpdate: (value) {
            if (controller.isClosed) return;
            if (value == 'null') {
              controller.add(null);
            } else {
              try {
                final data = jsonDecode(value) as Map<String, dynamic>;
                controller.add(_mapConvexRoomToOnlineRoom(data));
              } catch (e) {
                controller.add(null);
              }
            }
          },
          onError: (message, value) {
            if (controller.isClosed) return;
            controller.add(null);
          },
        )
        .then((handle) {
          subscription = handle;
        });

    return controller.stream;
  }

  Stream<OnlineRoom?> watchRoomHybrid(String roomCode) {
    final controller = StreamController<OnlineRoom?>.broadcast();
    SubscriptionHandle? subscription;
    Timer? pollTimer;
    bool isClosed = false;

    void emitRoom(OnlineRoom? room) {
      if (isClosed || controller.isClosed) return;
      controller.add(room);
    }

    _client
        .subscribe(
          name: 'rooms:getRoom',
          args: {'roomCode': roomCode.toUpperCase()},
          onUpdate: (value) {
            if (value == 'null') {
              emitRoom(null);
            } else {
              try {
                final data = jsonDecode(value) as Map<String, dynamic>;
                emitRoom(_mapConvexRoomToOnlineRoom(data));
              } catch (_) {
                emitRoom(null);
              }
            }
          },
          onError: (_, __) => emitRoom(null),
        )
        .then((handle) => subscription = handle);

    void poll() async {
      if (isClosed) return;
      try {
        final room = await getRoom(roomCode);
        emitRoom(room);
      } catch (_) {}
    }

    pollTimer = Timer.periodic(const Duration(seconds: 3), (_) => poll());
    poll();

    controller.onCancel = () {
      isClosed = true;
      subscription?.cancel();
      pollTimer?.cancel();
    };

    return controller.stream;
  }

  Future<bool> joinRoom({
    required String roomCode,
    required String playerId,
    required String playerName,
  }) async {
    final response = await _client.mutation(
      name: 'rooms:joinRoom',
      args: {
        'roomCode': roomCode.toUpperCase(),
        'playerId': playerId,
        'playerName': playerName,
      },
    );

    final data = jsonDecode(response) as Map<String, dynamic>;
    return data['success'] == true;
  }

  Future<void> leaveRoom({
    required String roomCode,
    required String playerId,
  }) async {
    await _client.mutation(
      name: 'rooms:leaveRoom',
      args: {'roomCode': roomCode.toUpperCase(), 'playerId': playerId},
    );
  }

  Future<void> updatePlayerName({
    required String roomCode,
    required String playerId,
    required String newName,
  }) async {
    await _client.mutation(
      name: 'rooms:updatePlayerName',
      args: {
        'roomCode': roomCode.toUpperCase(),
        'playerId': playerId,
        'newName': newName,
      },
    );
  }

  Future<void> startGame(String roomCode) async {
    await _client.mutation(
      name: 'rooms:startGame',
      args: {'roomCode': roomCode.toUpperCase()},
    );
  }

  Future<void> nextRound(String roomCode) async {
    await _client.mutation(
      name: 'rooms:nextRound',
      args: {'roomCode': roomCode.toUpperCase()},
    );
  }

  Future<void> endGame(String roomCode) async {
    await _client.mutation(
      name: 'rooms:endGame',
      args: {'roomCode': roomCode.toUpperCase()},
    );
  }

  Future<void> showResults(String roomCode) async {
    await _client.mutation(
      name: 'rooms:showResults',
      args: {'roomCode': roomCode.toUpperCase()},
    );
  }

  Future<void> deleteRoom(String roomCode) async {
    await _client.mutation(
      name: 'rooms:deleteRoom',
      args: {'roomCode': roomCode.toUpperCase()},
    );
  }

  OnlineRoom _mapConvexRoomToOnlineRoom(Map<String, dynamic> data) {
    return OnlineRoom.fromJson({
      'id': data['_id'],
      'room_code': data['roomCode'],
      'host_id': data['hostId'],
      'status': data['status'],
      'players': data['players'],
      'category': data['category'],
      'secret_word': data['secretWord'],
      'imposter_ids': data['imposterIds'],
      'imposter_count': data['imposterCount'],
      'created_at': DateTime.fromMillisecondsSinceEpoch(
        (data['_creationTime'] as num).toInt(),
      ).toIso8601String(),
      'showing_results': data['showingResults'] ?? false,
    });
  }
}
