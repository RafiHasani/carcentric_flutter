import 'package:carcentric/presentation/providers/car_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class CarCounterWidget extends ConsumerWidget {
  static const String path = '/CarCounterWidget';
  const CarCounterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCount = ref.watch(carStreamProvider);

    return asyncCount.when(
      loading: () => Center(child: const CircularProgressIndicator()),
      error: (err, stack) => Text('Error: $err'),
      data: (count) => Center(child: Text('Count: $count')),
    );
  }
}
