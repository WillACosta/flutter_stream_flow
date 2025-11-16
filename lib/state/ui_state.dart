import 'package:freezed_annotation/freezed_annotation.dart';

part 'ui_state.freezed.dart';

@freezed
class UiState<T, F> with _$UiState<T, F> {
  const UiState._();

  const factory UiState.idle() = Idle;
  const factory UiState.loading() = Loading;
  const factory UiState.error(F failure) = Error;
  const factory UiState.success(T data) = Success;

  bool get isIdle => maybeWhen(idle: () => true, orElse: () => false);
  bool get isLoading => maybeWhen(loading: () => true, orElse: () => false);
  bool get isSuccess => maybeMap(success: (_) => true, orElse: () => false);
  bool get isError => maybeWhen(error: (_) => true, orElse: () => false);
  T? get data => maybeWhen(success: (data) => data, orElse: () => null);
}
