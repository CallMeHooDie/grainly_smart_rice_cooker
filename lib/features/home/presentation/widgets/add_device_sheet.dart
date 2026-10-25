import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';

class AddDeviceSheet extends StatefulWidget {
  const AddDeviceSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (context) => const AddDeviceSheet(),
    );
  }

  @override
  State<AddDeviceSheet> createState() => _AddDeviceSheetState();
}

class _FoundDevice {
  const _FoundDevice(this.name, this.alreadyConnected);

  final String name;
  final bool alreadyConnected;
}

class _AddDeviceSheetState extends State<AddDeviceSheet> {
  static const List<_FoundDevice> _devices = [
    _FoundDevice('Grainly Pro 5L', true),
    _FoundDevice('Grainly Mini 3L', false),
  ];

  Timer? _timer;
  bool _scanning = true;
  String? _connecting;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _scanning = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _connect(String name) {
    setState(() => _connecting = name);
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(AppStrings.deviceAdded(name))),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.sp.lg,
          0,
          context.sp.lg,
          context.sp.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.addDevice, style: text.titleLarge),
            context.sp.md.h,
            if (_scanning)
              Padding(
                padding: EdgeInsets.symmetric(vertical: context.sp.xl),
                child: Center(
                  child: Column(
                    children: [
                      const CircularProgressIndicator(),
                      context.sp.lg.h,
                      Text(
                        AppStrings.scanning,
                        style: text.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Text(
                AppStrings.foundDevices,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              context.sp.sm.h,
              for (final device in _devices) _deviceRow(context, device),
            ],
          ],
        ),
      ),
    );
  }

  Widget _deviceRow(BuildContext context, _FoundDevice device) {
    final scheme = context.colors;
    final text = context.text;
    final busy = _connecting == device.name;

    Widget trailing;
    if (device.alreadyConnected) {
      trailing = Icon(Icons.check_circle_rounded, color: scheme.secondary);
    } else if (busy) {
      trailing = const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(strokeWidth: 2.5),
      );
    } else {
      trailing = TextButton(
        onPressed: _connecting == null ? () => _connect(device.name) : null,
        child: const Text(AppStrings.connect),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.sp.sm),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const SizedBox(
              width: 56,
              height: 56,
              child: AssetImageBox(
                asset: AppAssets.cooker,
                fallbackIcon: Icons.kitchen_rounded,
              ),
            ),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(device.name, style: text.titleSmall),
                Text(
                  device.alreadyConnected
                      ? AppStrings.alreadyConnected
                      : AppStrings.readyToPair,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
