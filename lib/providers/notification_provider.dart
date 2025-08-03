import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationProvider extends ChangeNotifier {
  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  List<AppNotification> _notifications_list = [];
  bool _isLoading = false;

  List<AppNotification> get notifications => _notifications_list;
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(initSettings);
  }

  Future<void> addNotification({
    required String title,
    required String body,
    String? payload,
    NotificationType type = NotificationType.info,
  }) async {
    final notification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      body: body,
      type: type,
      timestamp: DateTime.now(),
      isRead: false,
    );

    _notifications_list.insert(0, notification);
    notifyListeners();

    // Show local notification
    const androidDetails = AndroidNotificationDetails(
      'paper_generator_channel',
      'Paper Generator',
      channelDescription: 'Notifications for paper generation app',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      notification.hashCode,
      title,
      body,
      details,
      payload: payload,
    );
  }

  void markAsRead(String notificationId) {
    final index = _notifications_list.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications_list[index] = _notifications_list[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (int i = 0; i < _notifications_list.length; i++) {
      _notifications_list[i] = _notifications_list[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  void deleteNotification(String notificationId) {
    _notifications_list.removeWhere((n) => n.id == notificationId);
    notifyListeners();
  }

  void clearAllNotifications() {
    _notifications_list.clear();
    notifyListeners();
  }

  int get unreadCount {
    return _notifications_list.where((n) => !n.isRead).length;
  }

  List<AppNotification> getUnreadNotifications() {
    return _notifications_list.where((n) => !n.isRead).toList();
  }

  // Mock notifications for demonstration
  void loadMockNotifications() {
    _notifications_list = [
      AppNotification(
        id: '1',
        title: 'Paper Generated Successfully',
        body: 'Your Unit Test - Mathematics paper has been generated and is ready for download.',
        type: NotificationType.success,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isRead: false,
      ),
      AppNotification(
        id: '2',
        title: 'New Questions Available',
        body: '50 new questions have been added to the Mathematics question bank.',
        type: NotificationType.info,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
      ),
      AppNotification(
        id: '3',
        title: 'Paper Generation Failed',
        body: 'There was an error generating your Science paper. Please try again.',
        type: NotificationType.error,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      AppNotification(
        id: '4',
        title: 'System Update',
        body: 'New features have been added to the paper generation system.',
        type: NotificationType.warning,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];
    notifyListeners();
  }
}

enum NotificationType {
  info,
  success,
  warning,
  error,
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
    required this.isRead,
  });

  AppNotification copyWith({
    String? id,
    String? title,
    String? body,
    NotificationType? type,
    DateTime? timestamp,
    bool? isRead,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}