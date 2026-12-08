import 'package:flutter/material.dart';

import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/l10n/app_localizations.dart';

/// Champ de saisie unique intelligent pour lien, texte ou contexte.
class PrismaInput extends StatefulWidget {
  const PrismaInput({
    super.key,
    required this.controller,
    this.hint = '',
    this.onChanged,
    this.onClear,
    this.isValid = true,
    this.errorMessage,
    this.minLines = 4,
    this.maxLines = 8,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final bool isValid;
  final String? errorMessage;
  final int minLines;
  final int maxLines;

  @override
  State<PrismaInput> createState() => _PrismaInputState();
}

class _PrismaInputState extends State<PrismaInput> {
  late bool _hasText;

  @override
  void initState() {
    super.initState();
    _hasText = widget.controller.text.isNotEmpty;
    widget.controller.addListener(_updateHasText);
  }

  void _updateHasText() {
    final hasTextNow = widget.controller.text.isNotEmpty;
    if (_hasText != hasTextNow) {
      setState(() {
        _hasText = hasTextNow;
      });
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_updateHasText);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasError = !widget.isValid || widget.errorMessage != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: widget.controller,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          style: theme.textTheme.bodyLarge,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
          hintText: widget.hint.isNotEmpty
            ? widget.hint
            : AppLocalizations.of(context)!.importHint,
            suffixIcon: _hasText
                ? IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                    onPressed: () {
                      widget.controller.clear();
                      widget.onClear?.call();
                      widget.onChanged?.call('');
                    },
                  )
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.divider,
                width: hasError ? 1.5 : 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.primary,
                width: 2.0,
              ),
            ),
          ),
        ),
        if (widget.errorMessage != null) ...[
          const SizedBox(height: AppDimensions.space8),
          Text(
            widget.errorMessage!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.error,
            ),
          ),
        ],
      ],
    );
  }
}
