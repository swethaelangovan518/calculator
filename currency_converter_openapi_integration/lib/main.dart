import 'package:flutter/material.dart';
import 'package:frankfurter_api_client/api.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Currency Converter – OpenAPI Integration',
      home: CurrencyConverterPage(),
    );
  }
}

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  late final ApiClient _apiClient;
  late final DefaultApi _defaultApi;

  final TextEditingController _amountController = TextEditingController(
    text: '1',
  );
  String? _base;
  String? _target;
  Map<String, String> _currencies = const {};
  double? _convertedAmount;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _apiClient = ApiClient(basePath: 'https://api.frankfurter.app');
    _defaultApi = DefaultApi(_apiClient);
    _loadCurrencies();
  }

  Future<void> _loadCurrencies() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await _defaultApi.currenciesGet();
      setState(() {
        _currencies = (response ?? const {}).map(
          (k, v) => MapEntry(k, v.toString()),
        );
        _base = _base ?? 'EUR';
        _target = _target ?? 'USD';
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _convert() async {
    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || _base == null || _target == null) return;

    setState(() {
      _loading = true;
      _convertedAmount = null;
      _error = null;
    });

    try {
      final res = await _defaultApi.latestGet(base_: _base, symbols: _target);
      final rate = (res?.rates[_target] ?? 0.0).toDouble();
      setState(() => _convertedAmount = amount * rate);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyCodes = _currencies.keys.toList()..sort();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter – OpenAPI Integration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(_error!, style: const TextStyle(color: Colors.red)),
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    decoration: const InputDecoration(
                      labelText: 'Amount',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _base,
                    items: currencyCodes
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text('$c - ${_currencies[c]}'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _base = v),
                    decoration: const InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _target,
              items: currencyCodes
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text('$c - ${_currencies[c]}'),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _target = v),
              decoration: const InputDecoration(
                labelText: 'To',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _loading ? null : _convert,
                icon: const Icon(Icons.swap_horiz),
                label: _loading
                    ? const Text('Converting...')
                    : const Text('Convert'),
              ),
            ),
            const SizedBox(height: 16),
            if (_convertedAmount != null)
              Text(
                '${_amountController.text} ${_base ?? ''} = '
                '${_convertedAmount!.toStringAsFixed(4)} ${_target ?? ''}',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 8),
            Text(
              'Powered by generated OpenAPI client',
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
