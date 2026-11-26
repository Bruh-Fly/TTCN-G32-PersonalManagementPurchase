import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../app_routes.dart';
import '../controllers/home_controller.dart';
import '../l10n/l10n_ext.dart';
import '../models/account.dart';
import '../models/expense.dart';
import '../services/account_transaction_service.dart';
import '../services/category_service.dart';
import '../services/currency_service.dart';
import '../services/hive_service.dart';
import '../services/transaction_summary_service.dart';
import '../theme/app_colors.dart';
import '../utils/error_logger.dart';
import '../widgets/account/account_month_bar.dart';
import '../widgets/common/confirm_dialog.dart';
import '../widgets/common/empty_state.dart';
import '../widgets/month_picker_dialog.dart';

/// Màn Chi tiết tài khoản: thẻ tài khoản (viền trái vàng + bút chì sửa + icon tiền),
/// thanh tháng gọn 1 hàng, danh sách thu chi nhóm ngày, nút chuyển tháng trước và FAB "+".
class AccountTransactionsScreen extends StatefulWidget {
  final String accountId;

  const AccountTransactionsScreen({super.key, required this.accountId});

  @override
  State<AccountTransactionsScreen> createState() =>
      _AccountTransactionsScreenState();
}

class _AccountTransactionsScreenState extends State<AccountTransactionsScreen> {
  late final HomeController _controller = HomeController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..clearMaterialBanners();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Account? _findAccount() {
    for (final a in HiveService.getAccountBox().values) {
      if (a.id == widget.accountId) return a;
    }
    return null;
  }

  void _clearNotifications(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..clearMaterialBanners();
  }

  Future<void> _pickMonthYear(BuildContext context) async {
    final picked = await showMonthPickerDialog(
      context,
      month: _controller.selectedMonth,
      year: _controller.selectedYear,
    );
    if (picked != null) {
      _controller.setMonthYear(picked.month, picked.year);
    }
  }

  Future<void> _openEditAccount(BuildContext context, Account account) async {
    _clearNotifications(context);
    await Navigator.pushNamed(
      context,
      AppRoutes.addAccount,
      arguments: AddAccountArgs(account: account),
    );
  }

  Future<void> _openAddExpense(BuildContext context, Account account) async {
    _clearNotifications(context);
    await Navigator.pushNamed(
      context,
      AppRoutes.addExpense,
      arguments: AddExpenseArgs(
        initialAccountId: account.id,
        showSuccessSnackBar: false,
      ),
    );
  }

  Future<void> _openEditExpense(BuildContext context, Expense item) async {
    _clearNotifications(context);
    await Navigator.pushNamed(
      context,
      AppRoutes.addExpense,
      arguments: AddExpenseArgs(
        expense: item,
        showSuccessSnackBar: false,
      ),
    );
  }

  /// Xóa hẳn giao dịch ngay lập tức (không giữ trạng thái hoàn tác, không hiện SnackBar thành công).
  Future<bool> _confirmAndDelete(BuildContext context, Expense item) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.confirmDeleteTitle,
      content: l10n.confirmDeleteTransaction,
    );
    if (!confirmed || !context.mounted) return false;
    try {
      await AccountTransactionService.delete(item);
      if (context.mounted) _clearNotifications(context);
      return true;
    } catch (error, stackTrace) {
      ErrorLogger.log(
        'AccountTransactionsScreen.deleteExpense',
        error,
        stackTrace,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.deleteTransactionFailed)),
        );
      }
      return false;
    }
  }

  (int, int) _prevMonthYear() {
    if (_controller.selectedMonth == 1) {
      return (12, _controller.selectedYear - 1);
    }
    return (_controller.selectedMonth - 1, _controller.selectedYear);
  }

  Widget _buildPrevMonthButton(BuildContext context, int prevM, int prevY) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 96),
      child: Center(
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            shape: const StadiumBorder(),
            side: BorderSide(color: scheme.outlineVariant),
            foregroundColor: scheme.onSurfaceVariant,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          onPressed: _controller.previousMonth,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.monthShortLabel(prevM, prevY)),
              const SizedBox(width: 6),
              const Icon(Icons.arrow_back, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;

    return ListenableBuilder(
      listenable: Listenable.merge([
        _controller,
        CurrencyService.listenable,
        CategoryService.listenable,
        HiveService.getBox().listenable(),
        HiveService.getAccountBox().listenable(),
      ]),
      builder: (context, _) {
        final account = _findAccount();
        if (account == null) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(l10n.accountDetailTitle),
            ),
            body: EmptyState(
              icon: Icons.account_balance_wallet_outlined,
              message: l10n.accountNotFound,
            ),
          );
        }

        final summary = TransactionSummaryService.summarizeAccountMonth(
          HiveService.getBox().values,
          accountId: account.id,
          currencyCode: account.currencyCode,
          month: _controller.selectedMonth,
          year: _controller.selectedYear,
        );
        final groups = TransactionSummaryService.groupByDay(
          summary.items,
          currencyCode: account.currencyCode,
        );
        final (prevM, prevY) = _prevMonthYear();

        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(l10n.accountDetailTitle),
            actions: [
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz),
                onSelected: (value) {
                  if (value == 'edit') {
                    _openEditAccount(context, account);
                  } else if (value == 'month') {
                    _pickMonthYear(context);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'edit', child: Text(l10n.editAccount)),
                  PopupMenuItem(value: 'month', child: Text(l10n.selectMonth)),
                ],
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            heroTag: 'account_detail_add_fab',
            shape: const CircleBorder(),
            backgroundColor: colors.brandYellow,
            foregroundColor: colors.onBrandYellow,
            tooltip: l10n.addTransaction,
            onPressed: () {
              HapticFeedback.lightImpact();
              _openAddExpense(context, account);
            },
            child: const Icon(Icons.add),
          ),
          body: Column(
            children: [
              _AccountDetailCard(
                account: account,
                onEdit: () => _openEditAccount(context, account),
              ),
              AccountMonthBar(
                selectedMonth: _controller.selectedMonth,
                selectedYear: _controller.selectedYear,
                summary: summary,
                onPickMonthYear: () => _pickMonthYear(context),
              ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    if (groups.isEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 24),
                          child: Center(
                            child: Text(
                              l10n.noTransactionsYet,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      for (final group in groups) ...[
                        SliverToBoxAdapter(
                          child: AccountDailyHeader(group: group),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final item = group.items[index];
                            return Dismissible(
                              key: ValueKey('acc_tx_${item.key}'),
                              direction: DismissDirection.endToStart,
                              confirmDismiss: (_) =>
                                  _confirmAndDelete(context, item),
                              background: Container(
                                color: scheme.error,
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.delete_outline,
                                      color: scheme.onError,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      l10n.delete,
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(color: scheme.onError),
                                    ),
                                  ],
                                ),
                              ),
                              child: AccountTransactionRow(
                                item: item,
                                accountId: account.id,
                                accountCurrencyCode: account.currencyCode,
                                onTap: () => _openEditExpense(context, item),
                              ),
                            );
                          }, childCount: group.items.length),
                        ),
                      ],
                    SliverToBoxAdapter(
                      child: _buildPrevMonthButton(context, prevM, prevY),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AccountDetailCard extends StatelessWidget {
  final Account account;
  final VoidCallback onEdit;

  const _AccountDetailCard({required this.account, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final formattedBalance = CurrencyService.format(
      account.balance,
      currencyCode: account.currencyCode,
      showSymbol: false,
    );

    return Container(
      color: scheme.surface,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            border: Border(
              left: BorderSide(color: colors.brandYellow, width: 4),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          account.currencyCode,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              formattedBalance,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: account.balance < 0
                                    ? colors.expense
                                    : scheme.onSurface,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          tooltip: context.l10n.editAccount,
                          visualDensity: VisualDensity.compact,
                          onPressed: onEdit,
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 20,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.payments_outlined,
                size: 40,
                color: scheme.onSurfaceVariant.withValues(alpha: 0.45),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
