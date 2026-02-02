import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/app.dart';
import 'package:imposter_who/core/config/convex_config.dart';
import 'package:convex_flutter/convex_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ConvexClient.initialize(
    ConvexConfig(
      deploymentUrl: AppConvexConfig.deploymentUrl,
      clientId: AppConvexConfig.clientId,
      operationTimeout: const Duration(seconds: 30),
      healthCheckQuery: 'health:ping',
    ),
  );

  runApp(const ProviderScope(child: App()));
}
