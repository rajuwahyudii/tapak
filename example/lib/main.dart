import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:tapak/tapak.dart';

/// Dio client: every request goes through [TapakInterceptor].
final dio = Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'))
  ..interceptors.add(TapakInterceptor(enabled: kDebugMode));

/// `http` client: wrap any [http.Client] with [TapakHttpClient].
final httpClient = TapakHttpClient(http.Client(), enabled: kDebugMode);

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tapak Example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      // Put TapakOverlay in MaterialApp.builder so the floating button
      // stays on top of every route in the app.
      builder: (context, child) => TapakOverlay(
        enabled: kDebugMode,
        child: child!,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tapak Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Make some requests, then tap the floating Tapak button '
            'to open the inspector.',
          ),
          const SizedBox(height: 16),
          _Section('Dio', [
            _Action('GET /posts/1', () => dio.get('/posts/1')),
            _Action(
              'POST /posts',
              () => dio.post('/posts', data: {'title': 'Hello', 'userId': 1}),
            ),
            _Action('GET 404', () => dio.get('/does-not-exist')),
          ]),
          _Section('http', [
            _Action(
              'GET /users/1',
              () => httpClient.get(
                Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
              ),
            ),
          ]),
          _Section('Custom logs', [
            _Action(
                'info', () async => TapakLog.info('Auth', 'User signed in')),
            _Action(
              'warning',
              () async => TapakLog.warning('Cache', 'Cache is almost full'),
            ),
            _Action(
              'danger',
              () async => TapakLog.danger('Payment', 'Checkout failed'),
            ),
          ]),
          _Section('QA date simulation', [
            _Action('Simulate 2025-01-15', () async {
              TapakStore.instance.simulatedDate = DateTime(2025, 1, 15);
            }),
            _Action('Clear simulated date', () async {
              TapakStore.instance.simulatedDate = null;
            }),
          ]),
        ],
      ),
    );
  }
}

class _Action {
  const _Action(this.label, this.run);

  final String label;
  final Future<void> Function() run;
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.actions);

  final String title;
  final List<_Action> actions;

  Future<void> _press(_Action action) async {
    try {
      await action.run();
    } catch (_) {
      // Failed requests are captured by Tapak as well; nothing to do here.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final action in actions)
                FilledButton.tonal(
                  onPressed: () => _press(action),
                  child: Text(action.label),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
