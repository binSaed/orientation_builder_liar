import 'package:flutter/material.dart';

void main() => runApp(const OrientationDemoApp());

class OrientationDemoApp extends StatelessWidget {
  const OrientationDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OrientationBuilder vs MediaQuery',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => const _SheetContent(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deviceOrientation = MediaQuery.orientationOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Orientation: the two answers')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Device (MediaQuery): $deviceOrientation',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            const Text('Open the bottom sheet and compare the two values 👇'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => _openBottomSheet(context),
              child: const Text('Open bottom sheet'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetContent extends StatelessWidget {
  const _SheetContent();

  @override
  Widget build(BuildContext context) {
    final mediaQueryOrientation = MediaQuery.orientationOf(context);

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Inside the bottom sheet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          OrientationBuilder(
            builder: (context, orientation) {
              final wrong = orientation != mediaQueryOrientation;
              return _Row(
                label: 'OrientationBuilder',
                value: orientation.name,
                subtitle:
                    'compares THIS box: '
                    'w=${MediaQuery.sizeOf(context).width.toInt()} vs sheet height',
                bad: wrong,
              );
            },
          ),
          const SizedBox(height: 12),
          _Row(
            label: 'MediaQuery.orientationOf',
            value: mediaQueryOrientation.name,
            subtitle: 'reads the actual screen size',
            bad: false,
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.bad,
  });

  final String label;
  final String value;
  final String subtitle;
  final bool bad;

  @override
  Widget build(BuildContext context) {
    final color = bad ? Colors.red : Colors.green;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(bad ? Icons.close : Icons.check, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                value,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
