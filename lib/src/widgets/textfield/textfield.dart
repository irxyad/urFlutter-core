import 'package:flutter/material.dart';
import 'package:urflutter_core/src/extensions/context_extension.dart';
import 'package:urflutter_core/src/styles/styles.dart';
import 'package:urflutter_core/src/utils/app_dimension.dart';
import 'package:urflutter_core/src/widgets/textfield/enums/show_border_type.dart';

class UrTextField extends StatelessWidget {
  const UrTextField({
    super.key,
    this.label,
    this.subtitle,
    this.hintText,
    this.showBorder = ShowBorderType.none,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.maxLines,
    this.minLines,
    this.fillColor,
    this.textColor,
    this.hintColor,
    this.borderRadius,
    this.keyboardType,
    this.focusNode,
    this.textInputAction,
    this.labelColor,
    this.onEditingComplete,
    this.autoFocus = false,
    this.expands = false,
    this.enabled = true,
    this.filled = true,
    this.isUnfocusTapOutside = true,
    this.labelStyle,
    this.scrollController,
    this.labelMaxLines = 1,
  });

  final String? label;
  final String? hintText;
  final String? subtitle;

  final ShowBorderType showBorder;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextEditingController? controller;
  final int? maxLines;
  final int? minLines;
  final int labelMaxLines;

  final bool enabled;
  final bool filled;
  final bool isUnfocusTapOutside;
  final bool autoFocus;
  final bool expands;

  final Color? fillColor;
  final Color? labelColor;
  final Color? textColor;
  final Color? hintColor;

  final TextStyle? labelStyle;

  final BorderRadius? borderRadius;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;

  final ScrollController? scrollController;

  final VoidCallback? onEditingComplete;

  @override
  Widget build(BuildContext context) {
    final decoration = showBorder.getDecoration(borderRadius);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UrDimension.spacing / 4,
      children: [
        if (label != null)
          _Label(
            label!,
            false,
            labelColor ?? context.colorScheme.onSurface,
            textStyle: labelStyle ?? context.textTheme.titleMedium,
            subtitle: subtitle,
            maxLines: labelMaxLines,
            overflow: TextOverflow.ellipsis,
          ),
        TextField(
          controller: controller,
          expands: expands,
          maxLines: maxLines,
          autofocus: autoFocus,
          minLines: minLines ?? 1,
          enabled: enabled,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          scrollController: scrollController,
          onEditingComplete: onEditingComplete,
          scrollPhysics: const BouncingScrollPhysics(),
          onTapOutside: (_) {
            if (isUnfocusTapOutside) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          decoration: InputDecoration(
            filled: filled,
            fillColor: enabled ? fillColor : Colors.transparent,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            border: decoration.border,
            enabledBorder: decoration.enabledBorder,
            focusedBorder: decoration.focusedBorder,
            disabledBorder: decoration.disabledBorder,
            errorBorder: decoration.errorBorder,
            errorMaxLines: 2,
            focusedErrorBorder: decoration.focusedErrorBorder,
            hintText: hintText,
            hintMaxLines: 1,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: UrDimension.spacing / 1.5,
              vertical: UrDimension.spacing / 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(
    this.text,
    this.isRequired,
    this.color, {
    this.textStyle,
    this.subtitle,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final String? subtitle;
  final bool isRequired;
  final Color? color;
  final TextStyle? textStyle;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final style =
        textStyle ?? context.textTheme.bodyMedium!.copyWith(color: color);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: text),
              if (isRequired)
                TextSpan(
                  text: '*',
                  style: style.copyWith(color: Colors.red),
                ),
            ],
          ),
          style: style,
          maxLines: maxLines,
          overflow: overflow,
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: context.textTheme.bodySmall?.copyWith(
              color: UrColors.darkGray,
            ),
          ),
      ],
    );
  }
}
