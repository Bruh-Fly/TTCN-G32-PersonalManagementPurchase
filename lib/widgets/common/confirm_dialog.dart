import 'package:flutter/material.dart';

import '../../l10n/l10n_ext.dart';

/// Hộp thoại xác nhận dùng chung cho các thao tác xóa/thay thế quan trọng.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String content,
  String? cancelLabel,
  String? confirmLabel,
  bool isDestructive = true,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final l10n = ctx.l10n;
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(cancelLabel ?? l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              confirmLabel ?? l10n.delete,
              style: isDestructive
                  ? TextStyle(color: Theme.of(ctx).colorScheme.error)
                  : null,
            ),
          ),
        ],
      );
    },
  );
  return result == true;
}
