import 'package:flutter_stream_flow/flutter_stream_flow.dart';

import '../utils/utils.dart';

class HomeViewModel extends ViewModel<CounterData, AppFailure> {
  final _counter = 0.toStream();
  int get counter => _counter.value;

  Future<void> incrementAsyncCounter() async {
    updateState(UiState.loading());

    // Request async data (fake example)
    await Future.delayed(const Duration(milliseconds: 1000));
    _counter.add(counter + 1);

    updateState(
      UiState.success(
        CounterData(
          message: 'Data was requested with success!',
          value: counter.toString(),
        ),
      ),
    );
  }
}
