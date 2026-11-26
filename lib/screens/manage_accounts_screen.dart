import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../app_routes.dart';
import '../data/accounts/account_icon_catalog.dart';
import '../l10n/l10n_ext.dart';
import '../models/account.dart';
import '../services/account_transaction_service.dart';
import '../services/currency_service.dart';
import '../services/hive_service.dart';
import '../theme/app_colors.dart';
import '../widgets/common/confirm_dialog.dart';
import '../widgets/common/empty_state.dart';

class ManageAccountsScreen extends StatefulWidget {
  const ManageAccountsScreen({super.key});

  @override
  State<ManageAccountsScreen> createState() => _ManageAccountsScreenState();
}

class _ManageAccountsScreenState extends State<ManageAccountsScreen> {
  Future<void> _delete(BuildContext context, Account a) async {
    final l10n = context.l10n;
    final ok = await showConfirmDialog(
      context,
      title: l10n.deleteAccountTitle,
      content: l10n.deleteAccountContent(a.name),
    );
    if (!ok || !context.mounted) return;
    if (AccountTransactionService.accountIsUsed(a.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.deleteAccountInUse)),
      );
      return;
    }
    await a.delete();
  }

  Future<void> _reorder(List<Account> items, int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex--;
    final moved = items.removeAt(oldIndex);
    items.insert(newIndex, moved);
    final box = HiveService.getAccountBox();
    for (var i = 0; i < items.length; i++) {
      await box.putAt(i, items[i]);
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.manageAccounts),
        actions: [
          IconButton(
            tooltip: l10n.guide,
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(l10n.manageAccounts),
                content: Text(l10n.manageAccountsGuide),
              ),
            ),
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: ValueListenableBuilder<Box<Account>>(
        valueListenable: HiveService.getAccountBox().listenable(),
        builder: (context, box, _) {
          final items = box.values.toList();
          return Column(
            children: [
              Expanded(
                child: items.isEmpty
                    ? EmptyState(message: l10n.noAccountsYet)
                    : ReorderableListView.builder(
                        padding: const EdgeInsets.only(top: 8),
                        itemCount: items.length,
                        onReorder: (oldIndex, newIndex) =>
                            _reorder(items, oldIndex, newIndex),
                        itemBuilder: (context, i) {
                          final account = items[i];
                          return ListTile(
                            key: ValueKey(account.key),
                            tileColor: scheme.surface,
                            leading: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: colors.brandYellow,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                AccountIconCatalog.iconByCodePoint(
                                  account.iconCode,
                                ),
                                size: 26,
                                color: colors.onBrandYellow,
                              ),
                            ),
                            title: Text(account.name),
                            subtitle: Text(
                              '${account.type} · ${CurrencyService.format(account.balance, currencyCode: account.currencyCode)}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: l10n.deleteAccount,
                                  onPressed: () => _delete(context, account),
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                IconButton(
                                  tooltip: l10n.editAccount,
                                  onPressed: () => Navigator.pushNamed(
                                    context,
                                    AppRoutes.addAccount,
                                    arguments: AddAccountArgs(account: account),
                                  ),
                                  icon: Icon(
                                    Icons.edit,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                IconButton(
                                  tooltip: l10n.pinDefault,
                                  onPressed: () async {
                                    for (final item in items) {
                                      item.pinned = identical(item, account);
                                      await item.save();
                                    }
                                  },
                                  icon: Icon(
                                    account.pinned
                                        ? Icons.push_pin
                                        : Icons.push_pin_outlined,
                                    color: account.pinned
                                        ? scheme.onSurface
                                        : scheme.onSurfaceVariant,
                                  ),
                                ),
                                Icon(
                                  Icons.drag_handle,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.addAccount),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.add),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
