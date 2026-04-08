//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TimeSeriesResponse {
  /// Returns a new [TimeSeriesResponse] instance.
  TimeSeriesResponse({
    required this.amount,
    required this.base_,
    required this.startDate,
    required this.endDate,
    this.rates = const {},
  });

  num amount;

  String base_;

  DateTime startDate;

  DateTime endDate;

  Map<String, Map<String, num>> rates;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TimeSeriesResponse &&
    other.amount == amount &&
    other.base_ == base_ &&
    other.startDate == startDate &&
    other.endDate == endDate &&
    _deepEquality.equals(other.rates, rates);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (amount.hashCode) +
    (base_.hashCode) +
    (startDate.hashCode) +
    (endDate.hashCode) +
    (rates.hashCode);

  @override
  String toString() => 'TimeSeriesResponse[amount=$amount, base_=$base_, startDate=$startDate, endDate=$endDate, rates=$rates]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'amount'] = this.amount;
      json[r'base'] = this.base_;
      json[r'start_date'] = _dateFormatter.format(this.startDate.toUtc());
      json[r'end_date'] = _dateFormatter.format(this.endDate.toUtc());
      json[r'rates'] = this.rates;
    return json;
  }

  /// Returns a new [TimeSeriesResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TimeSeriesResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TimeSeriesResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TimeSeriesResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TimeSeriesResponse(
        amount: num.parse('${json[r'amount']}'),
        base_: mapValueOfType<String>(json, r'base')!,
        startDate: mapDateTime(json, r'start_date', r'')!,
        endDate: mapDateTime(json, r'end_date', r'')!,
        rates: mapCastOfType<String, dynamic>(json, r'rates')!,
      );
    }
    return null;
  }

  static List<TimeSeriesResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TimeSeriesResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TimeSeriesResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TimeSeriesResponse> mapFromJson(dynamic json) {
    final map = <String, TimeSeriesResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TimeSeriesResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TimeSeriesResponse-objects as value to a dart map
  static Map<String, List<TimeSeriesResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TimeSeriesResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TimeSeriesResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'amount',
    'base',
    'start_date',
    'end_date',
    'rates',
  };
}

