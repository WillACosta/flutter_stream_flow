import 'dart:async';

import 'package:flutter/widgets.dart';

/// Rebuilds the widget with the latest result from a given stream
class FlowBuilder<T> extends StatefulWidget {
  final Stream<T> stream;

  /// The build strategy currently used by this builder.
  ///
  /// This builder should not have any side
  /// effects as it may be called multiple times.
  final Widget Function(BuildContext, T) builder;

  final void Function()? onDone;
  final void Function(Object error, StackTrace stackTrace)? onError;

  const FlowBuilder({
    super.key,
    required this.stream,
    required this.builder,
    this.onDone,
    this.onError,
  });

  @override
  State<FlowBuilder<T>> createState() => _FlowBuilderState<T>();
}

class _FlowBuilderState<T> extends State<FlowBuilder<T>> {
  late StreamSubscription<T>? _subscription;
  late T? _currentValue;

  void _unsubscribe() {
    _subscription?.cancel();
    _subscription = null;
  }

  void _initSubscription() {
    _subscription = widget.stream.listen(
      (T event) {
        setState(() {
          _currentValue = event;
        });
      },
      onDone: () {
        setState(() {
          widget.onDone?.call();
        });
      },
      onError: (Object err, StackTrace st) {
        setState(() {
          widget.onError?.call(err, st);
        });
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _currentValue = null;
    _initSubscription();
  }

  @override
  void dispose() {
    _unsubscribe();
    super.dispose();
  }

  @override
  void didUpdateWidget(FlowBuilder<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.stream != widget.stream) {
      if (_subscription != null) {
        _unsubscribe();
      }

      _initSubscription();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentValue != null) {
      return widget.builder(context, _currentValue as T);
    }

    return const SizedBox.shrink();
  }
}
