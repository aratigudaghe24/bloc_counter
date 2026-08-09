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
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BLoC Counter',
        theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
        home: const CounterScreen(),
      ),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterBloc, CounterState>(
      listener: (context, state) {
        // Show message when counter reaches maximum
        if (state.counter == 10) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Maximum limit reached!',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }

        // Show message after reset
        if (state.counter == 0) {
          // Reset SnackBar is handled by Reset button below
        }
      },
      builder: (context, state) {
        final counter = state.counter;

        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,

            // Purple → Blue gradient
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF8E6DE8), Color(0xFF4D8DF7)],
              ),
            ),

            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  children: [
                    // -------------------------
                    // APP BAR / TITLE
                    // -------------------------
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 40),

                        const Text(
                          'BLoC Counter',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.20),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.info_outline,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // -------------------------
                    // COUNTER CARD
                    // -------------------------
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Counter icon
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8EEFF),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.bar_chart_rounded,
                              size: 40,
                              color: Color(0xFF4D7FF0),
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            'Current Count',
                            style: TextStyle(
                              color: Color(0xFF5D6680),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            '$counter',
                            style: const TextStyle(
                              color: Color(0xFF3478E5),
                              fontSize: 58,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // -------------------------
                    // INCREMENT BUTTON
                    // -------------------------
                    _ActionButton(
                      text: 'Increment',
                      icon: Icons.add,
                      color: const Color(0xFF2F80ED),
                      enabled: counter < 10,
                      onPressed: () {
                        if (counter < 10) {
                          context.read<CounterBloc>().add(Increment());
                        }
                      },
                    ),

                    const SizedBox(height: 14),

                    // -------------------------
                    // DECREMENT BUTTON
                    // -------------------------
                    _ActionButton(
                      text: 'Decrement',
                      icon: Icons.remove,
                      color: const Color(0xFFFFA500),
                      enabled: counter > 0,
                      onPressed: () {
                        if (counter > 0) {
                          context.read<CounterBloc>().add(Decrement());
                        }
                      },
                    ),

                    const SizedBox(height: 14),

                    // -------------------------
                    // RESET BUTTON
                    // -------------------------
                    _ActionButton(
                      text: 'Reset',
                      icon: Icons.refresh_rounded,
                      color: const Color(0xFFEC3D8F),
                      enabled: counter != 0,
                      onPressed: () {
                        context.read<CounterBloc>().add(Reset());

                        ScaffoldMessenger.of(context).hideCurrentSnackBar();

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Counter has been reset!',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: Color(0xFF222222),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),

                    const Spacer(),

                    // -------------------------
                    // INFORMATION CARD
                    // -------------------------
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.35),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.lightbulb_outline,
                              color: Color(0xFF7185B7),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Maximum Limit is 10',
                                  style: TextStyle(
                                    color: Color(0xFF25345C),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  counter == 10
                                      ? 'Maximum limit reached!'
                                      : 'Counter cannot go below 0',
                                  style: const TextStyle(
                                    color: Color(0xFF465477),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ======================================================
// REUSABLE BUTTON
// ======================================================

class _ActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final bool enabled;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: enabled ? onPressed : null,
        icon: Icon(icon, size: 24, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          disabledBackgroundColor: Colors.grey.shade400,
          disabledForegroundColor: Colors.white,
          elevation: 6,
          shadowColor: color.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
