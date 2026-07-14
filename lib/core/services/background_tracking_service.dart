import 'dart:async';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:dio/dio.dart';

class BackgroundTrackingService {
  /// Sets up background configuration settings for Android and iOS.
  static Future<void> initializeService() async {
    final service = FlutterBackgroundService();

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: false,
        isForegroundMode: true,
        notificationChannelId: 'driver_tracking_channel',
        initialNotificationTitle: 'Driver Tracking Active',
        initialNotificationContent: 'Sending location updates...',
      ),
      iosConfiguration: IosConfiguration(
        autoStart: false,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
    );
  }

  @pragma('vm:entry-point')
  static Future<bool> onIosBackground(ServiceInstance service) async {
    return true;
  }

  @pragma('vm:entry-point')
  static void onStart(ServiceInstance service) async {
    if (service is AndroidServiceInstance) {
      service.on('setAsForeground').listen((event) {
        service.setAsForegroundService();
      });
      service.on('setAsBackground').listen((event) {
        service.setAsBackgroundService();
      });
    }

    service.on('stopService').listen((event) {
      service.stopSelf();
    });

    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );

    // Poll current location every 4 seconds
    Timer.periodic(const Duration(seconds: 4), (timer) async {
      // Check if service is still running in background/foreground
      if (service is AndroidServiceInstance) {
        if (!(await service.isForegroundService())) {
          timer.cancel();
          return;
        }
      }

      try {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 3),
        );

        // Lightweight HTTP POST back to server
        await dio.post(
          'https://api.manicabs.com/driver/location',
          data: {
            'driverId': 'mock_driver_123',
            'latitude': position.latitude,
            'longitude': position.longitude,
            'timestamp': DateTime.now().toIso8601String(),
          },
        );

        service.invoke(
          'onLocationUpdate',
          {
            'latitude': position.latitude,
            'longitude': position.longitude,
          },
        );
      } catch (e) {
        service.invoke('onError', {'error': e.toString()});
      }
    });
  }

  /// Start background execution.
  static Future<void> startTracking() async {
    final service = FlutterBackgroundService();
    await service.startService();
  }

  /// Stop background execution.
  static void stopTracking() {
    final service = FlutterBackgroundService();
    service.invoke('stopService');
  }
}
