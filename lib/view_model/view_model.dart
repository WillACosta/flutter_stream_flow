import 'package:flutter_stream_flow/state/ui_state.dart';
import 'package:rxdart/rxdart.dart';

/// Base ViewModel class to hold and manage the stream state
abstract class ViewModel<T, F> {
  final _streamObject = BehaviorSubject<UiState<T, F>>()..add(UiState.idle());

  Stream<UiState<T, F>> get uiState$ => _streamObject.stream;

  /// Returns the last emitted value by the source stream,
  /// otherwise returns `UiState.idle()`
  UiState<T, F> get lastState {
    if (!_streamObject.hasValue) return const UiState.idle();
    return _streamObject.value;
  }

  void updateState(UiState<T, F> newState) {
    _streamObject.add(newState);
  }

  void dispose() => _streamObject.close();
}
