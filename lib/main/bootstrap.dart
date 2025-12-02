import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Boots up the Flutter application with proper initialization and error
/// handling.
Future<void> bootstrap(Future<Widget> Function(WidgetsBinding) builder) async {
  // * Ensure Flutter binding is initialized.
  final instance = WidgetsFlutterBinding.ensureInitialized();

  // * Lock the app to portrait mode globally. If a specific screen needs a
  // * different orientation, override it locally on that screen and restore
  // * this global setting on dispose.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // * Register error handlers. For more info, see:
  // * https://docs.flutter.dev/testing/errors
  _registerErrorHandlers();

  // * Entry point of the app
  runApp(await builder(instance));
}

void _registerErrorHandlers() {
  // * Show some error UI if any uncaught exception happens
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    log(details.toString());
  };
  // * Handle errors from the underlying platform/OS
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    log(error.toString());
    return true;
  };
  // * Show some error UI when any widget in the app fails to build
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('An error occurred'),
      ),
      body: Center(child: Text(details.toString())),
    );
  };
}
