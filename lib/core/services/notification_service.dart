import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

part 'notification_service.g.dart';

/// Notificação local agendada.
class LocalNotification {
  const LocalNotification({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
  });

  final int id;

  /// Horário local (fuso do aparelho).
  final DateTime at;
  final String title;
  final String body;
}

/// Notificações locais do lembrete diário (spec §4.9). Sobrescrito nos
/// testes.
abstract interface class NotificationService {
  /// Pede a permissão de notificação (Android 13+ e iOS). `true` se o app
  /// pode mostrar notificações.
  Future<bool> requestPermission();

  /// Cancela as notificações agendadas e agenda [notifications].
  Future<void> replaceAll(List<LocalNotification> notifications);

  /// Cancela todas as notificações agendadas.
  Future<void> cancelAll();
}

@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) =>
    LocalNotificationService(FlutterLocalNotificationsPlugin());

/// [NotificationService] com o `flutter_local_notifications`.
class LocalNotificationService implements NotificationService {
  LocalNotificationService(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  Future<void>? _ready;

  static const AndroidNotificationDetails _android = AndroidNotificationDetails(
    'lembrete_diario',
    'Lembrete diário',
    channelDescription: 'Lembrete para registrar uma refeição ou um treino.',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
  );

  static const NotificationDetails _details = NotificationDetails(
    android: _android,
    iOS: DarwinNotificationDetails(),
  );

  /// Inicializa o plugin e o fuso uma única vez.
  Future<void> _ensureReady() => _ready ??= _init();

  Future<void> _init() async {
    tz_data.initializeTimeZones();
    try {
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } catch (e) {
      // Fuso desconhecido: segue em UTC, que só desloca o horário.
      debugPrint('Fuso do aparelho indisponível: $e');
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // A permissão é pedida só ao ligar o lembrete (T22).
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  @override
  Future<bool> requestPermission() async {
    await _ensureReady();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      return await ios.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    return false;
  }

  @override
  Future<void> replaceAll(List<LocalNotification> notifications) async {
    await _ensureReady();
    await _plugin.cancelAll();
    for (final n in notifications) {
      await _plugin.zonedSchedule(
        id: n.id,
        scheduledDate: tz.TZDateTime.from(n.at, tz.local),
        notificationDetails: _details,
        // Lembrete não precisa de horário exato (sem permissão extra).
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: n.title,
        body: n.body,
      );
    }
  }

  @override
  Future<void> cancelAll() async {
    await _ensureReady();
    await _plugin.cancelAll();
  }
}
