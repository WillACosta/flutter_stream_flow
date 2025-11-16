import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

sealed class AppFailure {}

class UnexpectedFailure extends AppFailure {
  final String? message;
  UnexpectedFailure(this.message);
}

class InvalidArgumentsFailure extends AppFailure {}

@immutable
class CounterData extends Equatable {
  final String? message;
  final String value;

  const CounterData({this.message, required this.value});

  @override
  List<Object> get props => [value];
}
