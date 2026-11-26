import 'package:flutter/material.dart';

import '../../l10n/l10n_ext.dart';
import '../../services/transaction_summary_service.dart';
import '../../theme/app_colors.dart';
import '../common/amount_text.dart';

/// Header nhóm ngày trên danh sách giao dịch Trang chủ kèm tổng thu/chi của ngày đó.
class DailySectionHeader extends StatelessWidget {
  final DailyTransactionGroup group;

  const DailySectionHeader({super.key, required this.group});

  String _formatDayLabel(BuildContext context, DateTime day) {
    final isEn = context.isEnglish;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dd = day.day.toString().padLeft(2, '0');
    final mm = day.month.toString().padLeft(2, '0');

    if (day == today) return '${isEn ? 'Today' : 'Hôm nay'}, $dd/$mm';
    if (day == yesterday) return '${isEn ? 'Yesterday' : 'Hôm qua'}, $dd/$mm';

    final weekdays = isEn
        ? const <int, String>{
            DateTime.monday: 'Mon',
            DateTime.tuesday: 'Tue',
            DateTime.wednesday: 'Wed',
            DateTime.thursday: 'Thu',
            DateTime.friday: 'Fri',
            DateTime.saturday: 'Sat',
            DateTime.sunday: 'Sun',
          }
        : const <int, String>{
            DateTime.monday: 'Th 2',
            DateTime.tuesday: 'Th 3',
            DateTime.wednesday: 'Th 4',
            DateTime.thursday: 'Th 5',
            DateTime.friday: 'Th 6',
            DateTime.saturday: 'Th 7',
            DateTime.sunday: 'CN',
          };
    return '${weekdays[day.weekday] ?? ''}, $dd/$mm/${day.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      color: scheme.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _formatDayLabel(context, group.date),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (group.totalIncome > 0) ...[
                    AmountText(
                      amount: group.totalIncome,
                      currencyCode: group.currencyCode,
                      prefix: '+',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.income,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (group.totalExpense > 0) const SizedBox(width: 8),
                  ],
                  if (group.totalExpense > 0)
                    AmountText(
                      amount: group.totalExpense,
                      currencyCode: group.currencyCode,
                      prefix: '-',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.expense,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
