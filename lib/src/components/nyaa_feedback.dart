import 'package:flutter/material.dart';

import '../theme/nyaa_palette.dart';
import '../tokens/nyaa_tokens.dart';
import 'nyaa_controls.dart';

class NyaaEmptyState extends StatelessWidget {
  const NyaaEmptyState({
    required this.title,
    super.key,
    this.message,
    this.action,
    this.icon = Icons.inbox_outlined,
  });

  final String title;
  final String? message;
  final Widget? action;
  final IconData icon;

  @override
  Widget build(BuildContext context) =>
      _StateLayout(icon: icon, title: title, message: message, action: action);
}

class NyaaErrorState extends StatelessWidget {
  const NyaaErrorState({
    required this.title,
    super.key,
    this.message,
    this.onRetry,
    this.retryLabel = 'Retry',
  });

  final String title;
  final String? message;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) => _StateLayout(
    icon: Icons.error_outline,
    title: title,
    message: message,
    action: onRetry == null
        ? null
        : NyaaButton(label: retryLabel, onPressed: onRetry),
  );
}

class NyaaLoadingState extends StatelessWidget {
  const NyaaLoadingState({super.key, this.label = 'Chargement'});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: label,
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

class NyaaOfflineState extends StatelessWidget {
  const NyaaOfflineState({
    super.key,
    this.title = 'Hors ligne',
    this.message = 'Contenu disponible hors ligne',
  });

  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) => _StateLayout(
    icon: Icons.cloud_off_outlined,
    title: title,
    message: message,
  );
}

class _StateLayout extends StatelessWidget {
  const _StateLayout({
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NyaaSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: palette.textLow),
            const SizedBox(height: NyaaSpace.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (message != null) ...[
              const SizedBox(height: NyaaSpace.xs),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: NyaaSpace.md),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

Future<bool?> showNyaaConfirmation({
  required BuildContext context,
  required String title,
  required String message,
  String cancelLabel = 'Annuler',
  String confirmLabel = 'Confirmer',
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
}

Future<T?> showNyaaSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    builder: builder,
    showDragHandle: true,
  );
}
