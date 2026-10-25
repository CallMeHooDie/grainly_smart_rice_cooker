import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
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
    ..showSnackBar(const SnackBar(content: Text(AppStrings.childLockHint)));
}
