/// Factory for creating appropriate property input fields.
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/json_helpers.dart';

class PropertyFieldFactory {
  static Widget createField({
    required String label,
    required dynamic value,
    required ValueChanged<dynamic> onChanged,
    String? hint,
  }) {
    if (value is bool) {
      return _buildBoolField(label, value, onChanged);
    } else if (value is double || value is int) {
      return _buildNumberField(label, value, onChanged, hint);
    } else if (value is String && _isColorValue(value)) {
      return _buildColorField(label, value, onChanged);
    } else if (value is String) {
      return _buildTextField(label, value, onChanged, hint);
    }
    return _buildGenericField(label, value, onChanged);
  }

  static Widget _buildTextField(String label, String value, ValueChanged<dynamic> onChanged, String? hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 4),
          TextField(
            controller: TextEditingController(text: value),
            onChanged: onChanged,
            decoration: InputDecoration(hintText: hint, isDense: true, contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8)),
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  static Widget _buildNumberField(String label, num value, ValueChanged<dynamic> onChanged, String? hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 4),
          TextField(
            controller: TextEditingController(text: value.toString()),
            onChanged: (v) { final numValue = num.tryParse(v); if (numValue != null) onChanged(numValue); },
            keyboardType: TextInputType.number,
            decoration: InputDecoration(hintText: hint, isDense: true, contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8)),
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  static Widget _buildBoolField(String label, bool value, ValueChanged<dynamic> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          Switch(value: value, onChanged: onChanged, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        ],
      ),
    );
  }

  static Widget _buildColorField(String label, String value, ValueChanged<dynamic> onChanged) {
    final color = JsonHelpers.colorFromHex(value) ?? Colors.transparent;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () async {},
            child: Container(
              height: 36,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4), border: Border.all(color: AppTheme.border)),
              child: Center(
                child: Text(value, style: TextStyle(fontSize: 12, color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildGenericField(String label, dynamic value, ValueChanged<dynamic> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 4),
          TextField(
            controller: TextEditingController(text: value.toString()),
            onChanged: onChanged,
            decoration: const InputDecoration(isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8)),
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  static bool _isColorValue(String value) {
    return value.startsWith('#') && (value.length == 7 || value.length == 9);
  }
}
