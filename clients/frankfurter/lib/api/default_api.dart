//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class DefaultApi {
  DefaultApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// List supported currencies
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> currenciesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/currencies';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// List supported currencies
  Future<Map<String, String>?> currenciesGet() async {
    final response = await currenciesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return Map<String, String>.from(await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Map<String, String>'),);

    }
    return null;
  }

  /// Get historical exchange rates for a date
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] date (required):
  ///   Date in YYYY-MM-DD
  ///
  /// * [String] base_:
  ///
  /// * [String] symbols:
  Future<Response> dateGetWithHttpInfo(String date, { String? base_, String? symbols, }) async {
    // ignore: prefer_const_declarations
    final path = r'/{date}'
      .replaceAll('{date}', date);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (base_ != null) {
      queryParams.addAll(_queryParams('', 'base', base_));
    }
    if (symbols != null) {
      queryParams.addAll(_queryParams('', 'symbols', symbols));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get historical exchange rates for a date
  ///
  /// Parameters:
  ///
  /// * [String] date (required):
  ///   Date in YYYY-MM-DD
  ///
  /// * [String] base_:
  ///
  /// * [String] symbols:
  Future<RatesResponse?> dateGet(String date, { String? base_, String? symbols, }) async {
    final response = await dateGetWithHttpInfo(date,  base_: base_, symbols: symbols, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RatesResponse',) as RatesResponse;
    
    }
    return null;
  }

  /// Get latest exchange rates
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] base_:
  ///   Base currency code (e.g., EUR)
  ///
  /// * [String] symbols:
  ///   Comma-separated list of target currency codes
  Future<Response> latestGetWithHttpInfo({ String? base_, String? symbols, }) async {
    // ignore: prefer_const_declarations
    final path = r'/latest';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (base_ != null) {
      queryParams.addAll(_queryParams('', 'base', base_));
    }
    if (symbols != null) {
      queryParams.addAll(_queryParams('', 'symbols', symbols));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get latest exchange rates
  ///
  /// Parameters:
  ///
  /// * [String] base_:
  ///   Base currency code (e.g., EUR)
  ///
  /// * [String] symbols:
  ///   Comma-separated list of target currency codes
  Future<RatesResponse?> latestGet({ String? base_, String? symbols, }) async {
    final response = await latestGetWithHttpInfo( base_: base_, symbols: symbols, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RatesResponse',) as RatesResponse;
    
    }
    return null;
  }

  /// Get time series of exchange rates
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] start (required):
  ///   Start date in YYYY-MM-DD
  ///
  /// * [String] end (required):
  ///   End date in YYYY-MM-DD
  ///
  /// * [String] base_:
  ///
  /// * [String] symbols:
  Future<Response> startEndGetWithHttpInfo(String start, String end, { String? base_, String? symbols, }) async {
    // ignore: prefer_const_declarations
    final path = r'/{start}..{end}'
      .replaceAll('{start}', start)
      .replaceAll('{end}', end);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (base_ != null) {
      queryParams.addAll(_queryParams('', 'base', base_));
    }
    if (symbols != null) {
      queryParams.addAll(_queryParams('', 'symbols', symbols));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get time series of exchange rates
  ///
  /// Parameters:
  ///
  /// * [String] start (required):
  ///   Start date in YYYY-MM-DD
  ///
  /// * [String] end (required):
  ///   End date in YYYY-MM-DD
  ///
  /// * [String] base_:
  ///
  /// * [String] symbols:
  Future<TimeSeriesResponse?> startEndGet(String start, String end, { String? base_, String? symbols, }) async {
    final response = await startEndGetWithHttpInfo(start, end,  base_: base_, symbols: symbols, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'TimeSeriesResponse',) as TimeSeriesResponse;
    
    }
    return null;
  }
}
