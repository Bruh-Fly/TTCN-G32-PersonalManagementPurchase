import 'package:flutter/material.dart';

import '../../l10n/l10n_ext.dart';
import '../../models/expense.dart';
import '../../services/category_service.dart';
import '../../services/currency_service.dart';
import '../../services/transaction_summary_service.dart';
import '../../theme/app_colors.dart';
import '../category/category_icon.dart';

/// Thanh chọn tháng gọn 1 hàng dành riêng cho màn Chi tiết tài khoản:
/// bên trái "thg M YYYY ▾", bên phải "Chi tiêu: …  Thu nhập: …" (không có "₫"),
/// đường kẻ mảnh phía dưới.
class AccountMonthBar extends StatelessWidget {
  final int selectedMonth;
  final int selectedYear;
  final MonthlySummary summary;
  final VoidCallback onPickMonthYear;

  const AccountMonthBar({
    super.key,
    required this.selectedMonth,
    required this.selectedYear,
    required this.summary,
    required this.onPickMonthYear,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final expenseText = CurrencyService.format(
      summary.totalExpense,
      currencyCode: summary.currencyCode,
      showSymbol: false,
    );
    final incomeText = CurrencyService.format(
      summary.totalIncome,
      currencyCode: summary.currencyCode,
      showSymbol: false,
    );

    return Material(
      color: scheme.surface,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                InkWell(
                  onTap: onPickMonthYear,
                  borderRadius: BorderRadius.circular(8),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 40),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.monthShortLabel(selectedMonth, selectedYear),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.arrow_drop_down,
                          size: 20,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${l10n.expense}: $expenseText',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${l10n.income}: $incomeText',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: scheme.outlineVariant),
        ],
      ),
    );
  }
}

/// Header ngày gọn cho màn Chi tiết tài khoản: "25 thg 11   Thứ tư" bên trái,
/// tổng thu/chi của ngày bên phải (ẩn nếu ngày chỉ có Số tiền ban đầu).
class AccountDailyHeader extends StatelessWidget {
  final DailyTransactionGroup group;

  const AccountDailyHeader({super.key, required this.group});

  String _weekdayLabel(BuildContext context, int weekday) {
    final l10n = context.l10n;
    switch (weekday) {
      case DateTime.monday:
        return l10n.weekdayMonday;
      case DateTime.tuesday:
        return l10n.weekdayTuesday;
      case DateTime.wednesday:
        return l10n.weekdayWednesday;
      case DateTime.thursday:
        return l10n.weekdayThursday;
      case DateTime.friday:
        return l10n.weekdayFriday;
      case DateTime.saturday:
        return l10n.weekdaySaturday;
      case DateTime.sunday:
      default:
        return l10n.weekdaySunday;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    final dayLabel =
        '${l10n.dayMonthLabel(group.date.day, group.date.month)}   ${_weekdayLabel(context, group.date.weekday)}';

    final parts = <String>[];
    if (group.totalExpense > 0) {
      parts.add(
        '${l10n.expense}: ${CurrencyService.format(group.totalExpense, currencyCode: group.currencyCode, showSymbol: false)}',
      );
    }
    if (group.totalIncome > 0) {
      parts.add(
        '${l10n.income}: ${CurrencyService.format(group.totalIncome, currencyCode: group.currencyCode, showSymbol: false)}',
      );
    }

    return Material(
      color: scheme.surface,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    dayLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: mutedStyle,
                  ),
                ),
                if (parts.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        parts.join('  '),
                        maxLines: 1,
                        style: mutedStyle,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: scheme.outlineVariant),
        ],
      ),
    );
  }
}

/// Một dòng giao dịch gọn trong màn Chi tiết tài khoản:
/// icon tròn màu bên trái (hoặc lục giác trong vòng tròn vàng với Số tiền ban đầu),
/// tên danh mục ở giữa, số tiền căn phải KHÔNG có ký hiệu "₫".
class AccountTransactionRow extends StatelessWidget {
  final Expense item;
  final String accountId;
  final String accountCurrencyCode;
  final VoidCallback onTap;

  const AccountTransactionRow({
    super.key,
    required this.item,
    required this.accountId,
    required this.accountCurrencyCode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final isInitial = TransactionSummaryService.isInitialBalance(item);
    final isTransfer = item.isTransfer;
    final isIncomingTransfer =
        isTransfer && item.transferToAccountId == accountId;

    final matchedCategory = (isTransfer || isInitial)
        ? null
        : CategoryService.find(
            id: item.categoryId,
            name: item.category.isNotEmpty ? item.category : item.title,
            isIncome: item.isIncome,
          );

    final double displayAmount = isIncomingTransfer
        ? item.transferToAmount
        : item.amount;
    final String displayCode = isIncomingTransfer
        ? (item.transferToCurrencyCode.isNotEmpty
              ? item.transferToCurrencyCode
              : accountCurrencyCode)
        : (item.accountCurrencyCode.isNotEmpty
              ? item.accountCurrencyCode
              : accountCurrencyCode);

    final String prefix;
    final Color amountColor;
    if (isInitial) {
      prefix = '';
      amountColor = scheme.onSurfaceVariant;
    } else if (isTransfer) {
      prefix = isIncomingTransfer ? '+' : '-';
      amountColor = colors.transfer;
    } else if (item.isIncome) {
      prefix = '+';
      amountColor = colors.income;
    } else {
      prefix = '-';
      amountColor = colors.expense;
    }

    final formattedAmount =
        '$prefix${CurrencyService.format(displayAmount, currencyCode: displayCode, showSymbol: false)}';

    final String titleText;
    if (isInitial) {
      titleText = item.title.isNotEmpty
          ? item.title
          : context.l10n.initialBalanceLabel;
    } else if (isTransfer) {
      titleText = '${item.accountName} → ${item.transferToAccountName}';
    } else {
      titleText = matchedCategory?.name ?? item.title;
    }

    final Widget leading;
    if (isInitial) {
      leading = CircleAvatar(
        radius: 20,
        backgroundColor: colors.brandYellow,
        child: Icon(
          Icons.hexagon_outlined,
          size: 22,
          color: colors.onBrandYellow,
        ),
      );
    } else if (isTransfer) {
      leading = CircleAvatar(
        radius: 20,
        backgroundColor: colors.transfer.withValues(alpha: 0.16),
        child: Icon(Icons.swap_horiz, color: colors.transfer, size: 22),
      );
    } else if (matchedCategory != null) {
      leading = CategoryIcon(
        iconId: matchedCategory.iconId,
        colorHex: matchedCategory.colorHex,
        size: 40,
        iconSize: 22,
      );
    } else {
      leading = CircleAvatar(
        radius: 20,
        backgroundColor: amountColor.withValues(alpha: 0.16),
        child: Icon(Icons.monetization_on, color: amountColor, size: 22),
      );
    }

    return Material(
      color: scheme.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      titleText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: isInitial
                            ? scheme.onSurfaceVariant
                            : scheme.onSurface,
                      ),
                    ),
                    if (item.note.trim().isNotEmpty)
                      Text(
                        item.note.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                formattedAmount,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: amountColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
