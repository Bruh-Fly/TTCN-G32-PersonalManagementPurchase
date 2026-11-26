import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:money_checker/l10n/app_localizations.dart';
import 'package:money_checker/models/expense.dart';
import 'package:share_plus/share_plus.dart';

/// Nhãn đa ngôn ngữ dùng khi xuất tệp Excel (.xlsx).
class ExcelExportLabels {
  final String sheetName;
  final List<String> headers;
  final String expenseLabel;
  final String incomeLabel;
  final String transferLabel;
  final String shareText;

  const ExcelExportLabels({
    required this.sheetName,
    required this.headers,
    required this.expenseLabel,
    required this.incomeLabel,
    required this.transferLabel,
    required this.shareText,
  });

  factory ExcelExportLabels.fromL10n(AppLocalizations l10n) =>
      ExcelExportLabels(
        sheetName: l10n.excelSheetName,
        headers: [
          l10n.excelColDate,
          l10n.excelColType,
          l10n.excelColTitle,
          l10n.excelColNote,
          l10n.excelColCategory,
          l10n.excelColSourceAccount,
          l10n.excelColTargetAccount,
          l10n.excelColAmount,
          l10n.excelColReceivedAmount,
        ],
        expenseLabel: l10n.expense,
        incomeLabel: l10n.income,
        transferLabel: l10n.transfer,
        shareText: l10n.excelShareText,
      );

  static const ExcelExportLabels defaultVi = ExcelExportLabels(
    sheetName: 'Giao dịch',
    headers: [
      'Ngày',
      'Loại',
      'Tên giao dịch',
      'Ghi chú',
      'Danh mục',
      'Tài khoản nguồn',
      'Tài khoản đích',
      'Số tiền',
      'Số tiền nhận',
    ],
    expenseLabel: 'Chi tiêu',
    incomeLabel: 'Thu nhập',
    transferLabel: 'Chuyển khoản',
    shareText: 'Giao dịch Money Checker',
  );
}

class _XlsxEncodePayload {
  final String sheetName;
  final List<String> headers;
  final List<List<String>> rows;

  const _XlsxEncodePayload({
    required this.sheetName,
    required this.headers,
    required this.rows,
  });
}

Uint8List _encodeXlsxIsolate(_XlsxEncodePayload payload) {
  final headers = payload.headers;
  final dataRows = payload.rows;
  const escaper = HtmlEscape();
  String colName(int index) => String.fromCharCode(65 + index);
  String cell(int col, int row, String value, {bool number = false}) {
    final ref = '${colName(col)}$row';
    final safe = escaper.convert(value);
    if (number && safe.isNotEmpty) {
      return '<c r="$ref"><v>$safe</v></c>';
    }
    return '<c r="$ref" t="inlineStr"><is><t xml:space="preserve">$safe</t></is></c>';
  }

  final sheetBuf = StringBuffer(
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetData>',
  );
  sheetBuf.write('<row r="1">');
  for (var col = 0; col < headers.length; col++) {
    sheetBuf.write(cell(col, 1, headers[col]));
  }
  sheetBuf.write('</row>');

  for (var i = 0; i < dataRows.length; i++) {
    final rowNum = i + 2;
    final values = dataRows[i];
    sheetBuf.write('<row r="$rowNum">');
    for (var col = 0; col < values.length; col++) {
      sheetBuf.write(
        cell(col, rowNum, values[col], number: col == 7 || col == 8),
      );
    }
    sheetBuf.write('</row>');
  }
  sheetBuf.write('</sheetData></worksheet>');

  final archive = Archive();
  void add(String path, String contents) {
    final data = utf8.encode(contents);
    archive.addFile(ArchiveFile(path, data.length, data));
  }

  final safeSheetName = escaper.convert(payload.sheetName);

  add(
    '[Content_Types].xml',
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/></Types>',
  );
  add(
    '_rels/.rels',
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>',
  );
  add(
    'xl/workbook.xml',
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets><sheet name="$safeSheetName" sheetId="1" r:id="rId1"/></sheets></workbook>',
  );
  add(
    'xl/_rels/workbook.xml.rels',
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/></Relationships>',
  );
  add('xl/worksheets/sheet1.xml', sheetBuf.toString());

  final bytes = ZipEncoder().encode(archive);
  if (bytes == null) throw StateError('Failed to encode Excel file.');
  return Uint8List.fromList(bytes);
}

class ExcelService {
  static final DateFormat _dateFormat = DateFormat('dd/MM/yyyy');

  /// Tạo bytes `.xlsx` trên background isolate (`compute`) để tránh giật UI khi xuất nhiều dòng (G-04).
  static Future<Uint8List> buildXlsxBytes(
    List<Expense> expenses, {
    ExcelExportLabels labels = ExcelExportLabels.defaultVi,
  }) {
    final rows = List<List<String>>.generate(expenses.length, (i) {
      final item = expenses[i];
      return <String>[
        _dateFormat.format(item.date),
        item.isTransfer
            ? labels.transferLabel
            : item.isIncome
            ? labels.incomeLabel
            : labels.expenseLabel,
        item.title,
        item.note,
        item.isTransfer ? labels.transferLabel : item.category,
        item.accountName,
        item.isTransfer ? item.transferToAccountName : '',
        item.amount.toString(),
        item.isTransfer ? item.transferToAmount.toString() : '',
      ];
    }, growable: false);
    return compute(
      _encodeXlsxIsolate,
      _XlsxEncodePayload(
        sheetName: labels.sheetName,
        headers: labels.headers,
        rows: rows,
      ),
    );
  }

  static Future<void> exportAndShare(
    List<Expense> expenses, {
    ExcelExportLabels labels = ExcelExportLabels.defaultVi,
  }) async {
    final bytes = await buildXlsxBytes(expenses, labels: labels);
    final filename =
        'money_checker_${DateTime.now().millisecondsSinceEpoch}.xlsx';
    await Share.shareXFiles([
      XFile.fromData(
        bytes,
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        name: filename,
      ),
    ], text: labels.shareText);
  }
}
