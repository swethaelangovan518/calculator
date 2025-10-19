//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RatesResponse {
  /// Returns a new [RatesResponse] instance.
  RatesResponse({
    required this.amount,
    required this.base_,
    required this.date,
    this.rates = const {},
  });

  num amount;

  String base_;

  DateTime date;

  Map<String, num> rates;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RatesResponse &&
    other.amount == amount &&
    other.base_ == base_ &&
    other.date == date &&
    _deepEquality.equals(other.rates, rates);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (amount.hashCode) +
    (base_.hashCode) +
    (date.hashCode) +
    (rates.hashCode);

  @override
  String toString() => 'RatesResponse[amount=$amount, base_=$base_, date=$date, rates=$rates]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'amount'] = this.amount;
      json[r'base'] = this.base_;
      json[r'date'] = _dateFormatter.format(this.date.toUtc());
      json[r'rates'] = this.rates;
    return json;
  }

  /// Returns a new [RatesResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RatesResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RatesResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RatesResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RatesResponse(
        amount: num.parse('${json[r'amount']}'),
        base_: mapValueOfType<String>(json, r'base')!,
        date: mapDateTime(json, r'date', r'')!,
        rates: mapCastOfType<String, num>(json, r'rates')!,
      );
    }
    return null;
  }

  static List<RatesResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RatesResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RatesResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RatesResponse> mapFromJson(dynamic json) {
    final map = <String, RatesResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RatesResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RatesResponse-objects as value to a dart map
  static Map<String, List<RatesResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RatesResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RatesResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'amount',
    'base',
    'date',
    'rates',
  };
}

