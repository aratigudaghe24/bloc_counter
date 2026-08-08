import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/counter_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BLoC Counter App',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: BlocProvider(
        create: (_) => CounterBloc(),
        child: const CounterScreen(),
      ),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BLoC Counter App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      // BlocListener shows SnackBar when counter is reset
      body: BlocListener<CounterBloc, CounterState>(
        listener: (context, state) {
          if (state.counter == 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Counter has been reset!'),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },

        // BlocBuilder rebuilds the UI when state changes
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            final counter = state.counter;

            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Current Counter',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Counter Circle
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.deepPurple.shade100,
                      ),
                      child: Center(
                        child: Text(
                          '$counter',
                          style: const TextStyle(
                            fontSize: 70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Maximum value: 10',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Increment and Decrement buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: counter > 0
                              ? () {
                                  context.read<CounterBloc>().add(Decrement());
                                }
                              : null,
                          icon: const Icon(Icons.remove),
                          label: const Text('Decrement'),
                        ),

                        const SizedBox(width: 12),

                        ElevatedButton.icon(
                          onPressed: counter < 10
                              ? () {
                                  context.read<CounterBloc>().add(Increment());
                                }
                              : null,
                          icon: const Icon(Icons.add),
                          label: const Text('Increment'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Reset button
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<CounterBloc>().add(Reset());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),

                    const SizedBox(height: 20),

                    // Maximum message
                    if (counter == 10)
                      const Text(
                        'Maximum limit reached',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
