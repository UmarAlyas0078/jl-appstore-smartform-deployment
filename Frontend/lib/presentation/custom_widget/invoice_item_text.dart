import 'package:smart_form_deployment/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';

import '../../../app/config/app_icon.dart';

class InvoiceItemText extends StatefulWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const InvoiceItemText({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  State<InvoiceItemText> createState() => _InvoiceItemTextState();
}

class _InvoiceItemTextState extends State<InvoiceItemText> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
        child: MouseRegion(
          onEnter: (_) {
            setState(() {
              _isHovered = true;
            });
          },
          onExit: (_) {
            setState(() {
              _isHovered = false;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color:  (widget.selected || _isHovered) ? Colors.grey.shade200 : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                AppIcon.icDot.widget(),
                const SizedBox(width: 16),
                Expanded(
                  child: AppText.primary(
                    widget.text,
                    fontWeight: FontWeightType.semiBold,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
