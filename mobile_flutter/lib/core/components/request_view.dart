import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../constants/app_colors.dart';
import '../constants/app_enum.dart';
import '../constants/app_strings.dart';
import '../funcations/translation.dart';

class RequestView extends StatelessWidget {
  const RequestView({
    super.key,
    required this.status,
    required this.child,
    this.errorMessage = AppStrings.errGeneric,
    this.onRetry,
  });

  final RequestStatus status;
  final Widget child;
  final String errorMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case RequestStatus.init || RequestStatus.loading:
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        );
      case RequestStatus.failed:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  PhosphorIconsRegular.cloudSlash,
                  color: context.palette.muted,
                  size: 48,
                ),
                const SizedBox(height: 8),
                Text(errorMessage.trans, textAlign: TextAlign.center),
                if (onRetry != null)
                  TextButton(
                    onPressed: onRetry,
                    child: Text(AppStrings.retry.trans),
                  ),
              ],
            ),
          ),
        );
      case RequestStatus.success:
        return child;
    }
  }
}
