/// Helper utilities for JSON serialization/deserialization.
/// 
/// Provides type-safe conversion methods and null-safety helpers.
/// 
/// EXTENSION POINT: Add more conversion helpers as needed.
import 'package:flutter/material.dart';

class JsonHelpers {
  JsonHelpers._();

  /// Safely get a double from dynamic value
  static double? toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  /// Safely get an int from dynamic value
  static int? toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  /// Safely get a string from dynamic value
  static String? toString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  /// Convert Offset to JSON map
  static Map<String, dynamic> offsetToJson(Offset offset) {
    return {'x': offset.dx, 'y': offset.dy};
  }

  /// Convert JSON map to Offset
  static Offset? offsetFromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final x = toDouble(json['x']);
    final y = toDouble(json['y']);
    if (x == null || y == null) return null;
    return Offset(x, y);
  }

  /// Convert Size to JSON map
  static Map<String, dynamic> sizeToJson(Size size) {
    return {'width': size.width, 'height': size.height};
  }

  /// Convert JSON map to Size
  static Size? sizeFromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final width = toDouble(json['width']);
    final height = toDouble(json['height']);
    if (width == null || height == null) return null;
    return Size(width, height);
  }

  /// Convert Color to hex string
  static String colorToHex(Color color) {
    return '#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }

  /// Convert hex string to Color
  static Color? colorFromHex(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    try {
      String cleanHex = hex.replaceAll('#', '');
      if (cleanHex.length == 6) cleanHex = 'FF$cleanHex';
      return Color(int.parse(cleanHex, radix: 16));
    } catch (_) {
      return null;
    }
  }

  /// Deep clone a Map
  static Map<String, dynamic> deepClone(Map<String, dynamic> source) {
    final result = <String, dynamic>{};
    source.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        result[key] = deepClone(value);
      } else if (value is List) {
        result[key] = List.from(value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }
}
