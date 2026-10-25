import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_strings.dart';

class UpdateCheckDialog extends StatefulWidget {
  const UpdateCheckDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const UpdateCheckDialog(),
    );
  }

  @override
  State<UpdateCheckDialog> createState() => _UpdateCheckDialogState();
}

class _UpdateCheckDialogState extends State<UpdateCheckDialog> {
  double _progress = 0;
  Timer? _timer;

  bool get _done => _progress >= 1;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _progress += 0.05;
        if (_progress >= 1) {
          _progress = 1;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_done ? AppStrings.upToDate : AppStrings.checkingUpdates),
      content: _done
          ? const Text(AppStrings.upToDateInfo)
          : LinearProgressIndicator(
              value: _progress,
              borderRadius: BorderRadius.circular(8),
            ),
      actions: [
        if (_done)
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(AppStrings.done),
          ),
      ],
    );
  }
}
