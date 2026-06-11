import 'dart:async';
import 'package:nylo_framework/nylo_framework.dart';

class HomeController extends NyController {
  HomeController();

  // StreamController
  final StreamController<int> _streamController =
      StreamController<int>();

  // Stream getter
  Stream<int> get countdownStream => _streamController.stream;

  Timer? _timer;

  int _secondsRemaining = 60;

  bool _isRunning = false;

  // START
  void start() {
    if (_isRunning || _secondsRemaining <= 0) return;

    _isRunning = true;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        _secondsRemaining--;

        if (!_streamController.isClosed) {
          _streamController.add(_secondsRemaining);
        }

        if (_secondsRemaining <= 0) {
          timer.cancel();
          _isRunning = false;
        }
      },
    );
  }

  // PAUSE
  void pause() {
    _timer?.cancel();
    _isRunning = false;
  }

  // RESET
  void reset() {
    _timer?.cancel();

    _isRunning = false;

    _secondsRemaining = 60;

    if (!_streamController.isClosed) {
      _streamController.add(_secondsRemaining);
    }
  }

  // CLEANUP
  void cleanup() {
    _timer?.cancel();
    _streamController.close();
  }
}
