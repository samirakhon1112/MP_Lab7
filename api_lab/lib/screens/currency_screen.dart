// lib/screens/currency_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final ApiService _api = ApiService();
  final _dateController = TextEditingController();
  final _codeController = TextEditingController(text: 'all'); // default 'all'
  bool _loading = false;
  String? _error;
  List<dynamic> _rates = [];

  @override
  void dispose() {
    _dateController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _fetch() async {
    final code = _codeController.text.trim();
    final date = _dateController.text.trim();
    setState(() {
      _loading = true;
      _error = null;
      _rates = [];
    });
    try {
      if (code.isEmpty || code.toLowerCase() == 'all') {
        final data = await _api.fetchCbuAll(date: date.isEmpty ? null : date);
        setState(() => _rates = data);
      } else {
        final data = await _api.fetchCbuByCode(code.toUpperCase(), date: date.isEmpty ? null : date);
        setState(() => _rates = data);
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() => _loading = false);
    }
  }

  Widget _buildList() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return Center(child: Text('Error: $_error'));
    }
    if (_rates.isEmpty) return const Center(child: Text('No results'));
    return ListView.separated(
      itemCount: _rates.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (ctx, i) {
        final item = _rates[i] as Map<String, dynamic>;
        final name = item['CcyNm_RU'] ?? item['CcyNm_EN'] ?? item['CcyNm'] ?? '(name)';
        final code = item['Ccy'] ?? item['code'] ?? '(code)';
        final rate = item['Rate'] ?? item['rate'] ?? '(rate)';
        return ListTile(
          title: Text(name.toString()),
          subtitle: Text('Code: ${code.toString()}'),
          trailing: Text('${rate.toString()} UZS'),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CBU Currency Rates')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Date (YYYY-MM-DD) — leave empty for today',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(
                labelText: 'Currency code (USD, RUB) or "all"',
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _fetch,
                    child: const Text('Fetch Rates'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(child: _buildList()),
          ],
        ),
      ),
    );
  }
}
