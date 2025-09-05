import 'package:flutter/material.dart';
import '../design/design_tokens.dart';

/// Unified component library for consistent UI across the app
class UnifiedComponents {
  UnifiedComponents._();

  // ========== UNIFIED CARD COMPONENTS ==========

  /// Standard card with consistent styling
  static Widget standardCard({
    required Widget child,
    EdgeInsets? margin,
    EdgeInsets? padding,
    VoidCallback? onTap,
    Color? backgroundColor,
    double? elevation,
  }) {
    return Card(
      elevation: elevation ?? DesignTokens.elevation1,
      margin: margin ?? const EdgeInsets.all(DesignTokens.space2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
        child: Container(
          padding: padding ?? const EdgeInsets.all(DesignTokens.space3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
            color: backgroundColor,
          ),
          child: child,
        ),
      ),
    );
  }

  /// Elevated card for important content
  static Widget elevatedCard({
    required Widget child,
    EdgeInsets? margin,
    EdgeInsets? padding,
    VoidCallback? onTap,
    Color? backgroundColor,
  }) {
    return standardCard(
      child: child,
      margin: margin,
      padding: padding,
      onTap: onTap,
      backgroundColor: backgroundColor,
      elevation: DesignTokens.elevation3,
    );
  }

  /// Compact card for dense layouts
  static Widget compactCard({
    required Widget child,
    EdgeInsets? margin,
    EdgeInsets? padding,
    VoidCallback? onTap,
    Color? backgroundColor,
  }) {
    return standardCard(
      child: child,
      margin: margin ?? const EdgeInsets.all(DesignTokens.space1),
      padding: padding ?? const EdgeInsets.all(DesignTokens.space2),
      onTap: onTap,
      backgroundColor: backgroundColor,
    );
  }

  // ========== UNIFIED BUTTON COMPONENTS ==========

  /// Primary action button
  static Widget primaryButton({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    bool isLoading = false,
    bool isFullWidth = false,
    EdgeInsets? padding,
  }) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: FilledButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : icon != null
                ? Icon(icon, size: 16)
                : const SizedBox.shrink(),
        label: Text(text),
        style: FilledButton.styleFrom(
          padding: padding ??
              const EdgeInsets.symmetric(
                horizontal: DesignTokens.space4,
                vertical: DesignTokens.space2,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          ),
        ),
      ),
    );
  }

  /// Secondary action button
  static Widget secondaryButton({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    bool isLoading = false,
    bool isFullWidth = false,
    EdgeInsets? padding,
  }) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: OutlinedButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : icon != null
                ? Icon(icon, size: 16)
                : const SizedBox.shrink(),
        label: Text(text),
        style: OutlinedButton.styleFrom(
          padding: padding ??
              const EdgeInsets.symmetric(
                horizontal: DesignTokens.space4,
                vertical: DesignTokens.space2,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          ),
        ),
      ),
    );
  }

  /// Text button for subtle actions
  static Widget textButton({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    bool isLoading = false,
  }) {
    return TextButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : icon != null
              ? Icon(icon, size: 16)
              : const SizedBox.shrink(),
      label: Text(text),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space3,
          vertical: DesignTokens.space1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
        ),
      ),
    );
  }

  // ========== UNIFIED FORM COMPONENTS ==========

  /// Standard text input field
  static Widget textField({
    required String label,
    String? hint,
    String? errorText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool obscureText = false,
    TextInputType? keyboardType,
    int? maxLines,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool enabled = true,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines ?? 1,
      enabled: enabled,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: enabled ? null : Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space3,
          vertical: DesignTokens.space2,
        ),
      ),
    );
  }

  /// Dropdown field
  static Widget dropdownField<T>({
    required String label,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required void Function(T?) onChanged,
    String? Function(T?)? validator,
    String? errorText,
    Widget? prefixIcon,
    bool enabled = true,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      items: items,
      onChanged: enabled ? onChanged : null,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: enabled ? null : Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space3,
          vertical: DesignTokens.space2,
        ),
      ),
    );
  }

  // ========== UNIFIED HEADER COMPONENTS ==========

  /// Section header with title and optional action
  static Widget sectionHeader({
    required BuildContext context,
    required String title,
    Widget? action,
    IconData? icon,
    EdgeInsets? padding,
  }) {
    return Container(
      padding: padding ?? const EdgeInsets.all(DesignTokens.space3),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              padding: const EdgeInsets.all(DesignTokens.space1),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
              ),
              child: Icon(
                icon,
                size: 16,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: DesignTokens.space2),
          ],
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (action != null) action,
        ],
      ),
    );
  }

  /// Page header with title and description
  static Widget pageHeader({
    required BuildContext context,
    required String title,
    String? description,
    Widget? action,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(DesignTokens.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  padding: const EdgeInsets.all(DesignTokens.space2),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: DesignTokens.space3),
              ],
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (action != null) action,
            ],
          ),
          if (description != null) ...[
            const SizedBox(height: DesignTokens.space1),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ========== UNIFIED DATA COMPONENTS ==========

  /// Status chip with consistent styling
  static Widget statusChip({
    required String label,
    required Color color,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignTokens.space2,
        vertical: DesignTokens.space1,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: DesignTokens.space1),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: DesignTokens.fontSizeXs,
              fontWeight: DesignTokens.fontWeightMedium,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  /// Data table header
  static Widget dataTableHeader({
    required BuildContext context,
    required String title,
    Widget? action,
    bool showBorder = true,
  }) {
    return Container(
      padding: const EdgeInsets.all(DesignTokens.space3),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: showBorder
            ? Border(
                bottom: BorderSide(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (action != null) ...[
            const SizedBox(width: DesignTokens.space2),
            Flexible(child: action),
          ],
        ],
      ),
    );
  }

  /// Empty state component
  static Widget emptyState({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    Widget? action,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.space8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(DesignTokens.space6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(DesignTokens.radius2xl),
              ),
              child: Icon(
                icon,
                size: 48,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: DesignTokens.space4),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignTokens.space2),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: DesignTokens.space4),
              action,
            ],
          ],
        ),
      ),
    );
  }

  // ========== UNIFIED LAYOUT COMPONENTS ==========

  /// Standard spacing between sections
  static Widget sectionSpacing() {
    return const SizedBox(height: DesignTokens.space4);
  }

  /// Standard spacing between form fields
  static Widget fieldSpacing() {
    return const SizedBox(height: DesignTokens.space2);
  }

  /// Standard spacing between buttons
  static Widget buttonSpacing() {
    return const SizedBox(width: DesignTokens.space2);
  }

  /// Responsive grid layout
  static Widget responsiveGrid({
    required List<Widget> children,
    int crossAxisCount = 2,
    double childAspectRatio = 1.0,
    double spacing = DesignTokens.space2,
  }) {
    return GridView.count(
      crossAxisCount: crossAxisCount,
      childAspectRatio: childAspectRatio,
      crossAxisSpacing: spacing,
      mainAxisSpacing: spacing,
      children: children,
    );
  }
}