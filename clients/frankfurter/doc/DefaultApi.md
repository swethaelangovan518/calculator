# frankfurter_api_client.api.DefaultApi

## Load the API package
```dart
import 'package:frankfurter_api_client/api.dart';
```

All URIs are relative to *https://api.frankfurter.app*

Method | HTTP request | Description
------------- | ------------- | -------------
[**currenciesGet**](DefaultApi.md#currenciesget) | **GET** /currencies | List supported currencies
[**dateGet**](DefaultApi.md#dateget) | **GET** /{date} | Get historical exchange rates for a date
[**latestGet**](DefaultApi.md#latestget) | **GET** /latest | Get latest exchange rates
[**startEndGet**](DefaultApi.md#startendget) | **GET** /{start}..{end} | Get time series of exchange rates


# **currenciesGet**
> Map<String, String> currenciesGet()

List supported currencies

### Example
```dart
import 'package:frankfurter_api_client/api.dart';

final api_instance = DefaultApi();

try {
    final result = api_instance.currenciesGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->currenciesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**Map<String, String>**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dateGet**
> RatesResponse dateGet(date, base_, symbols)

Get historical exchange rates for a date

### Example
```dart
import 'package:frankfurter_api_client/api.dart';

final api_instance = DefaultApi();
final date = date_example; // String | Date in YYYY-MM-DD
final base_ = base__example; // String | 
final symbols = symbols_example; // String | 

try {
    final result = api_instance.dateGet(date, base_, symbols);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->dateGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **date** | **String**| Date in YYYY-MM-DD | 
 **base_** | **String**|  | [optional] 
 **symbols** | **String**|  | [optional] 

### Return type

[**RatesResponse**](RatesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **latestGet**
> RatesResponse latestGet(base_, symbols)

Get latest exchange rates

### Example
```dart
import 'package:frankfurter_api_client/api.dart';

final api_instance = DefaultApi();
final base_ = base__example; // String | Base currency code (e.g., EUR)
final symbols = symbols_example; // String | Comma-separated list of target currency codes

try {
    final result = api_instance.latestGet(base_, symbols);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->latestGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **base_** | **String**| Base currency code (e.g., EUR) | [optional] 
 **symbols** | **String**| Comma-separated list of target currency codes | [optional] 

### Return type

[**RatesResponse**](RatesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startEndGet**
> TimeSeriesResponse startEndGet(start, end, base_, symbols)

Get time series of exchange rates

### Example
```dart
import 'package:frankfurter_api_client/api.dart';

final api_instance = DefaultApi();
final start = start_example; // String | Start date in YYYY-MM-DD
final end = end_example; // String | End date in YYYY-MM-DD
final base_ = base__example; // String | 
final symbols = symbols_example; // String | 

try {
    final result = api_instance.startEndGet(start, end, base_, symbols);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->startEndGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **start** | **String**| Start date in YYYY-MM-DD | 
 **end** | **String**| End date in YYYY-MM-DD | 
 **base_** | **String**|  | [optional] 
 **symbols** | **String**|  | [optional] 

### Return type

[**TimeSeriesResponse**](TimeSeriesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

