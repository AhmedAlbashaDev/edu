import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for Firebase Messaging instance
final firebaseMessagingProvider = Provider<FirebaseMessaging>((ref) {
  return FirebaseMessaging.instance;
});

/// Provider for the notification service
final firebaseNotificationServiceProvider = Provider<FirebaseNotificationService>((ref) {
  return FirebaseNotificationService(ref);
});

/// Notification data model for handling different notification types
class NotificationData {
  final String? type;
  final String? orderId;
  final String? title;
  final String? body;
  final Map<String, dynamic>? data;

  NotificationData({
    this.type,
    this.orderId,
    this.title,
    this.body,
    this.data,
  });

  factory NotificationData.fromRemoteMessage(RemoteMessage message) {
    return NotificationData(
      type: message.data['type'],
      orderId: message.data['order_id'],
      title: message.notification?.title,
      body: message.notification?.body,
      data: message.data,
    );
  }

  /// Check if this is an order-related notification
  bool get isOrderNotification => type == 'order' || orderId != null;

  /// Check if this is a promotional notification
  bool get isPromotionalNotification => type == 'promotional';
}

/// Firebase Notification Service
/// Handles notification taps in all app states (foreground, background, terminated)
class FirebaseNotificationService {
  final Ref ref;
  late final FirebaseMessaging _messaging;

  FirebaseNotificationService(this.ref) {
    _messaging = ref.read(firebaseMessagingProvider);
  }

  /// Initialize the notification service
  Future<void> initialize() async {
    try {
      // Request notification permissions
      await _requestPermissions();

      // Handle initial message (when app is terminated)
      await _handleInitialMessage();

      // Listen for messages when app is in foreground
      _listenToForegroundMessages();

      // Listen for messages when app is opened from background
      _listenToMessageOpenedApp();

      // Get and log the FCM token
      await _getFCMToken();
    } catch (e) {
      debugPrint('Error initializing Firebase notification service: $e');
    }
  }

  /// Request notification permissions
  Future<void> _requestPermissions() async {
    try {
      NotificationSettings settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      debugPrint('Notification permission status: ${settings.authorizationStatus}');

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted permission');
      } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
        debugPrint('User granted provisional permission');
      } else {
        debugPrint('User declined or has not accepted permission');
      }
    } catch (e) {
      debugPrint('Error requesting notification permissions: $e');
    }
  }

  /// Handle initial message when app is terminated
  Future<void> _handleInitialMessage() async {
    try {
      RemoteMessage? initialMessage = await _messaging.getInitialMessage();
      if (initialMessage != null) {
        debugPrint('App opened from terminated state with notification');
        // await _handleNotificationTap(initialMessage);
      }
    } catch (e) {
      debugPrint('Error handling initial message: $e');
    }
  }

  /// Listen for messages when app is in foreground
  void _listenToForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Received foreground message: ${message.messageId}');

      final notificationData = NotificationData.fromRemoteMessage(message);

      // Show local notification or in-app notification
      // _showForegroundNotification(notificationData);
    });
  }

  /// Listen for messages when app is opened from background
  void _listenToMessageOpenedApp() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('App opened from background with notification: ${message.messageId}');
      // _handleNotificationTap(message);
    });
  }

  /// Handle notification tap in all app states
  // Future<void> _handleNotificationTap(RemoteMessage message) async {
  //   try {
  //     final notificationData = NotificationData.fromRemoteMessage(message);
  //
  //     // Wait for the app to be ready (in case it was terminated)
  //     await _waitForAppReady();
  //
  //     if (notificationData.isOrderNotification) {
  //       await _navigateToOrder(notificationData);
  //     } else if (notificationData.isPromotionalNotification) {
  //       await _navigateToHome();
  //     } else {
  //       // Default behavior: navigate to home
  //       await _navigateToHome();
  //     }
  //   } catch (e) {
  //     debugPrint('Error handling notification tap: $e');
  //     // Fallback: navigate to home
  //     await _navigateToHome();
  //   }
  // }

  // /// Show notification when app is in foreground
  // void _showForegroundNotification(NotificationData notificationData) {
  //   // Show custom notification banner
  //   ref.read(notificationBannerProvider.notifier).state = NotificationBannerData(
  //     title: notificationData.title ?? 'Notification',
  //     body: notificationData.body,
  //     onTap: () {
  //       if (notificationData.isOrderNotification) {
  //         // _navigateToOrder(notificationData);
  //       } else {
  //         // _navigateToHome();
  //       }
  //     },
  //     onDismiss: () {
  //       // Banner will be dismissed automatically
  //     },
  //   );
  //
  //   // Auto-dismiss after 5 seconds
  //   Future.delayed(const Duration(seconds: 8), () {
  //     ref.read(notificationBannerProvider.notifier).state = null;
  //   });
  // }
  //
  // /// Navigate to order view
  // Future<void> _navigateToOrder(NotificationData notificationData) async {
  //   try {
  //     final context = globalNavigatorKey.currentContext;
  //     if (context == null) return;
  //
  //     final orderId = notificationData.orderId;
  //     if (orderId == null) {
  //       debugPrint('Order ID is null, navigating to home instead');
  //       await _navigateToHome();
  //       return;
  //     }
  //
  //     // Create a minimal order model for navigation
  //     // You might want to fetch the full order details here
  //     final orderModel = OrderModel(id: int.tryParse(orderId));
  //
  //     // Navigate to order view
  //     CustomNavigator.push(
  //       context,
  //       OrderView(orderModel: orderModel),
  //     );
  //
  //     debugPrint('Navigated to order view for order ID: $orderId');
  //   } catch (e) {
  //     debugPrint('Error navigating to order: $e');
  //     await _navigateToHome();
  //   }
  // }
  //
  // /// Navigate to home screen
  // Future<void> _navigateToHome() async {
  //   try {
  //     final context = globalNavigatorKey.currentContext;
  //     if (context == null) return;
  //
  //     // Navigate to root view (which shows the home tab)
  //     CustomNavigator.pushAndRemoveUntil(
  //       context,
  //       const RootView(),
  //     );
  //
  //     debugPrint('Navigated to home screen');
  //   } catch (e) {
  //     debugPrint('Error navigating to home: $e');
  //   }
  // }
  //
  // /// Wait for the app to be ready (useful when app is launched from terminated state)
  // Future<void> _waitForAppReady() async {
  //   int attempts = 0;
  //   const maxAttempts = 50; // 5 seconds max wait
  //
  //   while (globalNavigatorKey.currentContext == null && attempts < maxAttempts) {
  //     await Future.delayed(const Duration(milliseconds: 100));
  //     attempts++;
  //   }
  //
  //   if (attempts >= maxAttempts) {
  //     debugPrint('App ready timeout - proceeding anyway');
  //   }
  // }

  /// Get FCM token for server-side messaging
  Future<String?> _getFCMToken() async {
    try {
      String? token = await _messaging.getToken();
      debugPrint('FCM Token: $token');

      // Here you would typically send the token to your server
      // to associate it with the user for targeted messaging

      return token;
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
      return null;
    }
  }

  /// Subscribe to a topic for group notifications
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      debugPrint('Subscribed to topic: $topic');
    } catch (e) {
      debugPrint('Error subscribing to topic $topic: $e');
    }
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      debugPrint('Unsubscribed from topic: $topic');
    } catch (e) {
      debugPrint('Error unsubscribing from topic $topic: $e');
    }
  }

  /// Get current FCM token (public method)
  Future<String?> getToken() async {
    return await _messaging.getToken();
  }

  /// Handle token refresh
  void onTokenRefresh(Function(String) onTokenRefresh) {
    _messaging.onTokenRefresh.listen(onTokenRefresh);
  }
}

/// Background message handler (must be top-level function)
/// This function will be called when the app is in the background
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.messageId}');

  // You can perform background tasks here
  // Note: This runs in a separate isolate, so you can't access UI or Riverpod providers

  // Log the notification data for debugging
  debugPrint('Background notification data: ${message.data}');
  debugPrint('Background notification title: ${message.notification?.title}');
  debugPrint('Background notification body: ${message.notification?.body}');
}
