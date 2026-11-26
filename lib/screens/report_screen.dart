import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../app_routes.dart';
import '../l10n/l10n_ext.dart';
import '../services/budget_service.dart';
import '../services/currency_service.dart';
import '../services/hive_service.dart';
import '../theme/app_colors.dart';
import '../utils/ui_helpers.dart';
import '../widgets/budget_widgets.dart';
import '../widgets/common/amount_text.dart';
import '../widgets/month_picker_dialog.dart';
import 'account_screen.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int currentTab = 0; // 0: Phân tích, 1: Tài khoản
  int selectedMonth = DateTime.now().month;
  int selectedYear = DateTime.now().year;

  Future<void> _pickMonth() async {
    final r = await showMonthPickerDialog(
      context,
      month: selectedMonth,
      year: selectedYear,
    );
    if (r != null) {
      setState(() {
        selectedMonth = r.month;
        selectedYear = r.year;
      });
    }
  }

  void _openBudget() => Navigator.pushNamed(
    context,
    AppRoutes.budgetManage,
    arguments: BudgetManageArgs(
      initialMonth: selectedMonth,
      initialYear: selectedYear,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Column(
        children: [
          T4Header(
            labels: [l10n.reportTabAnalytics, l10n.reportTabAccounts],
            index: currentTab,
            onChanged: (i) => setState(() => currentTab = i),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: Listenable.merge([
                CurrencyService.listenable,
                HiveService.getBox().listenable(),
                HiveService.getBudgetBox().listenable(),
              ]),
              builder: (context, _) {
                if (currentTab == 1) return const AccountScreen();
                final expenses = HiveService.getBox().values;
                final budgets = HiveService.getBudgetBox().values;
                final income = BudgetService.totalIncome(
                  expenses,
                  selectedMonth,
                  selectedYear,
                );
                final expense = BudgetService.totalExpense(
                  expenses,
                  selectedMonth,
                  selectedYear,
                );
                final summary = BudgetService.summarizeMonthly(
                  budgets,
                  expenses,
                  selectedMonth,
                  selectedYear,
                );

                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
                  child: Column(
                    children: [
                      _statsCard(context, expense, income),
                      const SizedBox(height: 16),
                      BudgetInfoCard(
                        title: l10n.monthlyBudget,
                        summary: summary,
                        trailing: Icon(
                          Icons.chevron_right,
                          color: scheme.onSurfaceVariant,
                        ),
                        onTap: _openBudget,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsCard(BuildContext context, double expense, double income) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final nowYear = DateTime.now().year;
    final monthText = selectedYear == nowYear
        ? (context.isEnglish ? 'M$selectedMonth' : 'Thg $selectedMonth')
        : l10n.monthShortLabel(selectedMonth, selectedYear);
    final title = '${l10n.monthlyStats} - $monthText';
    final balance = CurrencyService.subtract(income, expense);

    Widget stat(String label, double value, Color valueColor) => Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.bodySmall),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: AmountText(
                amount: value,
                style: theme.textTheme.titleMedium?.copyWith(color: valueColor),
              ),
            ),
          ],
        ),
      ),
    );

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _pickMonth,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(title, style: theme.textTheme.titleMedium),
                  ),
                  Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  stat(l10n.expense, expense, colors.expense),
                  stat(l10n.income, income, colors.income),
                  stat(
                    l10n.balance,
                    balance,
                    balance < 0 ? colors.expense : scheme.onSurface,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
