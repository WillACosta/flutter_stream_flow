import 'package:rxdart/rxdart.dart';

extension StreamFlowExtension<T> on T {
  /// Create a stream [BehaviorSubject] from the value
  BehaviorSubject<T> toStream() => BehaviorSubject<T>.seeded(this);
}
