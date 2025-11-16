import 'dart:async';

import 'package:flutter/widgets.dart';

import '../state/ui_state.dart';

class FlowUiStateBuilder<T, F> extends StatefulWidget {
  final Stream<UiState<T, F>> stream;
  final Function(BuildContext, UiState<T, F>) builder;

  final UiState<T, F>? initialState;
  final void Function()? onDone;
  final Function? onError;

  const FlowUiStateBuilder({
    super.key,
    required this.stream,
    required this.builder,
    this.initialState,
    this.onDone,
    this.onError,
  });

  @override
  State<FlowUiStateBuilder<T, F>> createState() =>
      _FlowUiStateBuilderState<T, F>();
}

class _FlowUiStateBuilderState<T, F> extends State<FlowUiStateBuilder<T, F>> {
  late StreamSubscription _subscription;
  late UiState<T, F> _currentState;

  @override
  void initState() {
    _initSubscription();
    _currentState = widget.initialState ?? UiState<T, F>.idle();
    super.initState();
  }

  @override
  void dispose() {
    _unsubscribe();
    super.dispose();
  }

  void _initSubscription() {
    _subscription = widget.stream.listen(
      (event) {
        _currentState = event;
        setState(() {});
      },
      onDone: widget.onDone,
      onError: widget.onError,
    );
  }

  void _unsubscribe() {
    _subscription.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _currentState);
  }
}
