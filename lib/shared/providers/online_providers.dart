import 'package:convex_flutter/convex_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/shared/models/online_room.dart';
import 'package:imposter_who/shared/services/room_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

final roomServiceProvider = Provider<RoomService>((ref) {
  return RoomService(ConvexClient.instance);
});

final deviceIdProvider = FutureProvider<String>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  var deviceId = prefs.getString('device_id');

  if (deviceId == null) {
    deviceId = const Uuid().v4();
    await prefs.setString('device_id', deviceId);
  }

  return deviceId;
});

final currentRoomCodeProvider = StateProvider<String?>((ref) => null);

final currentRoomProvider = StreamProvider<OnlineRoom?>((ref) {
  final roomCode = ref.watch(currentRoomCodeProvider);
  if (roomCode == null) return Stream.value(null);

  final roomService = ref.watch(roomServiceProvider);
  return roomService.watchRoomHybrid(roomCode);
});

final onlinePlayerNameProvider = StateProvider<String>((ref) => '');
