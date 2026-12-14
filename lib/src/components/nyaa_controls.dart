import 'package:flutter/material.dart';

import '../theme/nyaa_palette.dart';
import '../tokens/nyaa_tokens.dart';

enum NyaaRelief { raised, flat, inset }

enum NyaaButtonVariant { primary, secondary, ghost, destructive }

class NyaaSurface extends StatelessWidget {
  const NyaaSurface({
    super.key,
    this.child,
    this.relief = NyaaRelief.raised,
    this.padding,
    this.borderRadius,
    this.color,
    this.margin,
  });

  final Widget? child;
  final NyaaRelief relief;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? color;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    final radius = borderRadius ?? NyaaRadii.rMd;
    final surfaceColor =
        color ??
        switch (relief) {
          NyaaRelief.inset => palette.surfaceSunken,
          NyaaRelief.flat => palette.surface,
          NyaaRelief.raised => palette.surfaceRaised,
        };
    final shadows = switch (relief) {
      NyaaRelief.raised => [
        BoxShadow(
          color: palette.clayShadow.withValues(alpha: 0.28),
          blurRadius: 18,
          offset: const Offset(6, 8),
        ),
        BoxShadow(
          color: palette.clayLight.withValues(alpha: 0.50),
          blurRadius: 14,
          offset: const Offset(-5, -5),
        ),
      ],
      NyaaRelief.inset => [
        BoxShadow(
          color: palette.clayShadow.withValues(alpha: 0.22),
          blurRadius: 10,
          offset: const Offset(3, 4),
          spreadRadius: -2,
        ),
        BoxShadow(
          color: palette.clayLight.withValues(alpha: 0.22),
          blurRadius: 8,
          offset: const Offset(-2, -2),
          spreadRadius: -2,
        ),
      ],
      NyaaRelief.flat => const <BoxShadow>[],
    };

    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: radius,
        border: Border.all(color: palette.hairline.withValues(alpha: 0.45)),
        boxShadow: shadows,
      ),
      child: child,
    );
  }
}

class NyaaButton extends StatelessWidget {
  const NyaaButton({
    required this.label,
    super.key,
    this.onPressed,
    this.icon,
    this.variant = NyaaButtonVariant.primary,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final NyaaButtonVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    final button = switch (variant) {
      NyaaButtonVariant.primary => FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: palette.accentSoft,
          foregroundColor: palette.onAccent,
          shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rSm),
        ),
      ),
      NyaaButtonVariant.secondary => OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.textHigh,
          side: BorderSide(color: palette.hairline),
          shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rSm),
        ),
      ),
      NyaaButtonVariant.ghost => TextButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(label),
        style: TextButton.styleFrom(foregroundColor: palette.actionAccent),
      ),
      NyaaButtonVariant.destructive => FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: palette.danger,
          foregroundColor: Colors.white,
          shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rSm),
        ),
      ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class NyaaIconButton extends StatelessWidget {
  const NyaaIconButton({
    required this.icon,
    required this.tooltip,
    super.key,
    this.onPressed,
    this.selected = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      isSelected: selected,
      icon: Icon(icon),
      selectedIcon: Icon(icon),
    );
  }
}

class NyaaChip extends StatelessWidget {
  const NyaaChip({
    required this.label,
    super.key,
    this.selected = false,
    this.onSelected,
    this.avatar,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final Widget? avatar;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      avatar: avatar,
      shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rPill),
    );
  }
}

class NyaaTextField extends StatelessWidget {
  const NyaaTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hintText,
    this.prefixIcon,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    this.obscureText = false,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hintText;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction? textInputAction;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: textInputAction,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: prefixIcon,
        filled: true,
        border: const OutlineInputBorder(borderRadius: NyaaRadii.rSm),
      ),
    );
  }
}

class NyaaSwitch extends StatelessWidget {
  const NyaaSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) =>
      Switch(value: value, onChanged: onChanged);
}

class NyaaCheckbox extends StatelessWidget {
  const NyaaCheckbox({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) =>
      Checkbox(value: value, onChanged: onChanged);
}

class NyaaSlider extends StatelessWidget {
  const NyaaSlider({
    required this.value,
    required this.onChanged,
    super.key,
    this.min = 0,
    this.max = 1,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;

  @override
  Widget build(BuildContext context) => Slider(
    value: value.clamp(min, max),
    onChanged: onChanged,
    min: min,
    max: max,
  );
}

class NyaaSelect<T> extends StatelessWidget {
  const NyaaSelect({
    required this.value,
    required this.items,
    required this.onChanged,
    super.key,
    this.label,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(borderRadius: NyaaRadii.rSm),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class NyaaProgressBar extends StatelessWidget {
  const NyaaProgressBar({
    required this.value,
    super.key,
    this.height = 5,
    this.color,
  });

  final double value;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    return ClipRRect(
      borderRadius: NyaaRadii.rPill,
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        color: color ?? palette.accent,
        backgroundColor: palette.surfaceSunken,
      ),
    );
  }
}

class NyaaSettingTile extends StatelessWidget {
  const NyaaSettingTile({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: NyaaSpace.md,
          vertical: NyaaSpace.xxs,
        ),
        leading: leading,
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}

class NyaaSettingsSection extends StatelessWidget {
  const NyaaSettingsSection({
    required this.title,
    required this.children,
    super.key,
    this.description,
  });

  final String title;
  final String? description;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    return Padding(
      padding: const EdgeInsets.only(bottom: NyaaSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          if (description != null) ...[
            const SizedBox(height: NyaaSpace.xxs),
            Text(description!, style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: NyaaSpace.xs),
          NyaaSurface(
            relief: NyaaRelief.flat,
            color: palette.surface,
            padding: EdgeInsets.zero,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
