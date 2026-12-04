import 'package:bee_fit/core/services/notification_service.dart';

class FakeNotificationService implements NotificationService {
  FakeNotificationService({this.grantPermission = true});

  bool grantPermission;

  List<LocalNotification> scheduled = [];

  int permissionRequests = 0;
  int cancelCalls = 0;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return grantPermission;
  }

  @override
  Future<void> replaceAll(List<LocalNotification> notifications) async {
    scheduled = [...notifications];
  }

  @override
  Future<void> cancelAll() async {
    cancelCalls++;
    scheduled = [];
  }
}
