import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../features/documents/models/quotation.dart';
import '../brand_pdf_theme.dart';
import '../pdf_engine.dart';

/// قالب عرض السعر — RTL عربي بهوية الشركة المُمرَّرة.
class QuotationTemplate extends DocumentTemplate<Quotation> {
  // أرقام لاتينية لتفادي مشاكل bidi مع الأرقام العربية في الجداول
  static final _money = NumberFormat('#,##0.00', 'en');
  static final _date = DateFormat('yyyy/MM/dd');

  @override
  Future<Uint8List> build(BrandPdfTheme theme, Quotation data) async {
    final doc = pw.Document();

    pw.TextStyle cell({bool bold = false, PdfColor? color}) => pw.TextStyle(
          font: bold ? theme.bold : theme.regular,
          fontSize: 10,
          color: color,
        );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        theme: theme.pageTheme,
        margin: const pw.EdgeInsets.fromLTRB(36, 32, 36, 40),
        header: (context) => buildBrandHeader(theme, 'عرض سعر'),
        footer: (context) => buildBrandFooter(theme, context),
        build: (context) => [
          // بيانات المستند والعميل
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromInt(0xFFF5F5F5),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('العميل: ${data.customerName}', style: cell(bold: true)),
                    pw.Text('الهاتف: ${data.customerPhone}', style: cell()),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('رقم العرض: ${data.number}', style: cell(bold: true)),
                    pw.Text('التاريخ: ${_date.format(data.date)}', style: cell()),
                    pw.Text('صالح لمدة: ${data.validityDays} يوم', style: cell()),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 14),

          // جدول البنود
          pw.TableHelper.fromTextArray(
            headers: ['م', 'البيان', 'الكمية', 'سعر الوحدة', 'الإجمالي'],
            data: [
              for (final (index, item) in data.items.indexed)
                [
                  '${index + 1}',
                  item.description,
                  '${item.quantity}',
                  _money.format(item.unitPrice),
                  _money.format(item.total),
                ],
            ],
            headerStyle: pw.TextStyle(
              font: theme.bold,
              fontSize: 10,
              color: PdfColors.white,
            ),
            headerDecoration: pw.BoxDecoration(color: theme.primary),
            cellStyle: cell(),
            cellAlignment: pw.Alignment.centerRight,
            cellAlignments: {
              0: pw.Alignment.center,
              2: pw.Alignment.center,
              3: pw.Alignment.center,
              4: pw.Alignment.center,
            },
            columnWidths: {
              0: const pw.FlexColumnWidth(0.6),
              1: const pw.FlexColumnWidth(4),
              2: const pw.FlexColumnWidth(1),
              3: const pw.FlexColumnWidth(1.5),
              4: const pw.FlexColumnWidth(1.5),
            },
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFFAFAFA)),
          ),
          pw.SizedBox(height: 14),

          // الإجماليات
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.SizedBox(
                width: 220,
                child: pw.Column(
                  children: [
                    _totalRow('المجموع', data.subtotal, data.currency, cell()),
                    if (data.discount > 0)
                      _totalRow('الخصم', -data.discount, data.currency, cell()),
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 8, vertical: 6),
                      decoration: pw.BoxDecoration(
                        color: theme.primary,
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text('الإجمالي النهائي',
                              style: pw.TextStyle(
                                  font: theme.bold,
                                  fontSize: 11,
                                  color: PdfColors.white)),
                          pw.Text(
                            '${_money.format(data.total)} ${data.currency}',
                            style: pw.TextStyle(
                                font: theme.bold,
                                fontSize: 11,
                                color: PdfColors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ملاحظات وشروط
          if (data.notes != null) ...[
            pw.SizedBox(height: 18),
            pw.Text('ملاحظات وشروط:', style: cell(bold: true)),
            pw.SizedBox(height: 4),
            pw.Text(data.notes!, style: cell()),
          ],

          pw.SizedBox(height: 40),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('التوقيع: ______________________', style: cell()),
              pw.Text('الختم', style: cell()),
            ],
          ),
        ],
      ),
    );

    return doc.save();
  }

  pw.Widget _totalRow(
      String label, double value, String currency, pw.TextStyle style) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: style),
          pw.Text('${_money.format(value)} $currency', style: style),
        ],
      ),
    );
  }
}
