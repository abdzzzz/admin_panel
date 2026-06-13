import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../core/brand/brands.dart';
import '../../../core/pdf/brand_pdf_theme.dart';
import '../../../core/pdf/doc_number.dart';
import '../../../core/pdf/templates/quotation_template.dart';
import '../models/quotation.dart';

/// معاينة عرض سعر تجريبي ببيانات نموذجية —
/// يثبت أن نفس القالب يطلع بهوية الشركة المختارة وقت البناء.
class QuotationPreviewScreen extends ConsumerWidget {
  const QuotationPreviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brand = ref.watch(brandProvider);

    final sample = Quotation(
      number: formatDocNumber(brand.quotationPrefix, DateTime.now().year, 1),
      date: DateTime.now(),
      customerName: 'م. أحمد علي',
      customerPhone: '+218 91 234 5678',
      items: const [
        QuotationItem(
            description: 'نظام إضاءة ذكية KNX — صالة رئيسية',
            quantity: 8,
            unitPrice: 450),
        QuotationItem(
            description: 'كاميرا مراقبة داخلية 4MP', quantity: 6, unitPrice: 320),
        QuotationItem(
            description: 'محرك ستائر ذكي مع التركيب', quantity: 4, unitPrice: 600),
        QuotationItem(
            description: 'برمجة وتشغيل النظام', quantity: 1, unitPrice: 1500),
      ],
      discount: 500,
      notes: 'الأسعار شاملة التركيب. الضمان سنتان على الأجهزة وسنة على البرمجة.',
    );

    return PdfPreview(
      build: (format) async {
        final theme = await BrandPdfTheme.load(brand);
        return QuotationTemplate().build(theme, sample);
      },
      canChangePageFormat: false,
      canChangeOrientation: false,
      pdfFileName: '${sample.number}.pdf',
    );
  }
}
