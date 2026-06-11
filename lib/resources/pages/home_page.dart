import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '../../app/controllers/home_controller.dart';
import '../widgets/timer_button_widget.dart';

class HomePage extends NyStatefulWidget<HomeController> {
  static RouteView path = ("/home", (_) => HomePage());

  HomePage({super.key})
      : super(
          child: () => _HomePageState(),
        );
}

class _HomePageState extends NyPage<HomePage> {
  @override
  HomeController get controller => widget.controller;

  @override
  void dispose() {
    controller.cleanup();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      appBar: AppBar(
        title: const Text("Countdown Timer"),
        backgroundColor: Colors.black,
      ),

      body: StreamBuilder<int>(
        stream: controller.countdownStream,

        initialData: 60,

        builder: (context, snapshot) {
          final seconds = snapshot.data ?? 60;

          return Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                _buildTimerDisplay(seconds),

                const SizedBox(height: 30),

                _buildProgressBar(seconds, 60),

                const SizedBox(height: 40),

                _buildControlButtons(),
              ],
            ),
          );
        },
      ),
    );
  }

  // TIMER DISPLAY
  Widget _buildTimerDisplay(int seconds) {
    final isUrgent = seconds <= 10;

    return Container(
      width: 220,
      height: 220,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        border: Border.all(
          color: isUrgent ? Colors.red : Colors.blue,
          width: 8,
        ),
      ),

      child: Center(
        child: Text(
          _formatTime(seconds),

          style: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.bold,
            color: isUrgent ? Colors.red : Colors.white,
          ),
        ),
      ),
    );
  }

  // FORMAT TIME
  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;

    final remainingSeconds = seconds % 60;

    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  // PROGRESS BAR
  Widget _buildProgressBar(
    int seconds,
    int totalSeconds,
  ) {
    return LinearProgressIndicator(
      value: seconds / totalSeconds,

      minHeight: 12,

      backgroundColor: Colors.grey[800],

      valueColor: const AlwaysStoppedAnimation<Color>(
        Colors.blue,
      ),
    );
  }

  // BUTTONS
  Widget _buildControlButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [

        TimerButtonWidget(
          label: "Start",
          color: Colors.blue,
          onPressed: () => controller.start(),
        ),

        TimerButtonWidget(
          label: "Pause",
          color: Colors.purple,
          onPressed: () => controller.pause(),
        ),

        TimerButtonWidget(
          label: "Reset",
          color: Colors.red,
          onPressed: () => controller.reset(),
        ),
      ],
    );
  }
}
