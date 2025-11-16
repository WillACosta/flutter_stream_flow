import 'package:example/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stream_flow/flutter_stream_flow.dart';

import 'view_model.dart';

class HomeView extends StatefulWidget {
  final HomeViewModel viewModel;
  const HomeView({super.key, required this.viewModel});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  HomeViewModel get _viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.uiState$.listen((state) {
      setState(() {
        state.whenOrNull(
          success: (data) => context.showSnackBar(message: data.message),
          error: (failure) {
            // You can improve this by using Freezed to generate custom
            // factories methods for each failure type
            // or add your own method chaining with extensions

            if (failure is UnexpectedFailure) {
              context.showSnackBar(
                message: failure.message ?? 'Oops! Something went wrong!',
              );
            }

            // Do something
          },
        );
      });
    });
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Stream State Demo')),
      body: FlowUiStateBuilder(
        stream: _viewModel.uiState$,
        builder: (_, state) {
          return state.maybeWhen(
            idle: () => Center(child: Text('Tap the button to start ...')),
            success: (data) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('You have pushed the button this many times:'),
                  Text(
                    data.value,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
            loading: () => Center(child: CircularProgressIndicator()),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _viewModel.incrementAsyncCounter(),
        tooltip: 'Increment',
        child: Icon(Icons.add),
      ),
    );
  }
}
