import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/l10n/app_strings.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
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
  const _FoundDevice({required this.isPro, required this.alreadyConnected});

  final bool isPro;
  final bool alreadyConnected;

  String nameOf(AppStrings s) => isPro ? s.deviceProName : s.deviceMiniName;
}

class _AddDeviceSheetState extends State<AddDeviceSheet> {
  static const List<_FoundDevice> _devices = [
    _FoundDevice(isPro: true, alreadyConnected: true),
    _FoundDevice(isPro: false, alreadyConnected: false),
  ];

  Timer? _timer;
  bool _scanning = true;
  _FoundDevice? _connecting;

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

  void _connect(_FoundDevice device) {
    setState(() => _connecting = device);
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(context.s.deviceAdded(device.nameOf(context.s))),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.sp.lg,
          0,
          context.sp.lg,
          context.sp.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.s.addDevice, style: text.titleLarge),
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
                        context.s.scanning,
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
                context.s.foundDevices,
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
    final busy = _connecting == device;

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
        onPressed: _connecting == null ? () => _connect(device) : null,
        child: Text(context.s.connect),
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
                Text(device.nameOf(context.s), style: text.titleSmall),
                Text(
                  device.alreadyConnected
                      ? context.s.alreadyConnected
                      : context.s.readyToPair,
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
