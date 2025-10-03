// Define which data types you want to access on Android
import 'package:health/health.dart';

final List<HealthDataType> dataTypesAndroid = [
  HealthDataType.STEPS,
  HealthDataType.HEART_RATE,
];

// Define which data types you want to access on iOS
final List<HealthDataType> dataTypesIOS = [
  HealthDataType.STEPS,
  HealthDataType.HEART_RATE,
];

enum AppState {
  DATA_NOT_FETCHED,
  FETCHING_DATA,
  DATA_READY,
  NO_DATA,
  AUTHORIZED,
  AUTH_NOT_GRANTED,
  DATA_ADDED,
  DATA_DELETED,
  DATA_NOT_ADDED,
  DATA_NOT_DELETED,
  STEPS_READY,
  HEALTH_CONNECT_STATUS,
  PERMISSIONS_REVOKING,
  PERMISSIONS_REVOKED,
  PERMISSIONS_NOT_REVOKED,
}
