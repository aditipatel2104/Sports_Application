import 'dart:async';
import 'package:flutter/material.dart';

class CountdownTimerWidget extends StatefulWidget {
  final DateTime targetDate;
  final TextStyle textStyle;

  const CountdownTimerWidget({Key? key, required this.targetDate, required this.textStyle}) : super(key: key);

  @override
  _CountdownTimerWidgetState createState() => _CountdownTimerWidgetState();
}

class _CountdownTimerWidgetState extends State<CountdownTimerWidget> {
  late Timer _timer;
  Duration _remaining = Duration();

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _updateTime();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    final difference = widget.targetDate.difference(now);
    setState(() {
      _remaining = difference.isNegative ? Duration.zero : difference;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int weeks = _remaining.inDays ~/ 7;
    int days = _remaining.inDays % 7;
    int hours = _remaining.inHours % 24;
    int minutes = _remaining.inMinutes % 60;
    int seconds = _remaining.inSeconds % 60;

    return Wrap(
      spacing: 8,
      children: [
        _timeCard(weeks, 'Weeks'),
        _timeCard(days, 'Days'),
        _timeCard(hours, 'Hr'),
        _timeCard(minutes, 'Min'),
        _timeCard(seconds, 'Sec'),
      ],
    );
  }

  Widget _timeCard(int value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value.toString().padLeft(2, '0'),
          style: widget.textStyle.copyWith
            (fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(label,
            style: widget.textStyle.copyWith
              (fontSize: 12,
            fontWeight: FontWeight.normal,
            ),
        ),
      ],
    );
  }
}
