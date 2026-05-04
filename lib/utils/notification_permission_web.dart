import 'dart:html' as html;

Future<void> requestNotificationPermission() async {
  html.Notification.requestPermission();
}