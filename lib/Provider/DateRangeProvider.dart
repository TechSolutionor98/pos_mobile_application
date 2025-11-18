import 'package:flutter/material.dart';

class DateRangeProvider extends ChangeNotifier {
  DateTime? _startDate;
  DateTime? _endDate;

  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;

  void setRange(DateTime? start, DateTime? end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  void clearRange() {
    _startDate = null;
    _endDate = null;
    notifyListeners();
  }

  String get formattedRange {
    if (_startDate == null || _endDate == null) return 'Select Date';
    if (_startDate == _endDate) return _formatDate(_startDate!);
    return "${_formatDate(_startDate!)} - ${_formatDate(_endDate!)}";
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }
}
