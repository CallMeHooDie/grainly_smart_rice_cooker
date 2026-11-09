import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';

void runUnlessLocked(BuildContext context, VoidCallback action) {
  final locked = context.read<CookerCubit>().state.childLock;
  if (!locked) {
    action();
    return;
  }

  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(context.s.childLockHint)));
}
