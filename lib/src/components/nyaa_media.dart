import 'package:flutter/material.dart';

import '../theme/nyaa_palette.dart';
import '../tokens/nyaa_tokens.dart';
import 'nyaa_controls.dart';

class NyaaImage extends StatelessWidget {
  const NyaaImage({
    required this.image,
    required this.aspectRatio,
    super.key,
    this.fit = BoxFit.cover,
    this.placeholder,
  });

  final ImageProvider<Object>? image;
  final double aspectRatio;
  final BoxFit fit;
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) {
    final fallback = placeholder ?? const _ImageFallback();
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: image == null
          ? fallback
          : Image(
              image: image!,
              fit: fit,
              errorBuilder: (context, error, stackTrace) => fallback,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded || frame != null) return child;
                return fallback;
              },
            ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    return Container(
      key: const Key('nyaa-image-fallback'),
      color: palette.surfaceSunken,
      alignment: Alignment.center,
      child: Icon(Icons.image_outlined, color: palette.textLow, size: 30),
    );
  }
}

class NyaaPosterCard extends StatelessWidget {
  const NyaaPosterCard({
    required this.title,
    super.key,
    this.image,
    this.subtitle,
    this.metadata = const [],
    this.badge,
    this.progress,
    this.onTap,
    this.width = 176,
  });

  final String title;
  final ImageProvider<Object>? image;
  final String? subtitle;
  final List<String> metadata;
  final String? badge;
  final double? progress;
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final palette = context.nyaaPalette;
    return SizedBox(
      width: width,
      child: Semantics(
        button: onTap != null,
        label: title,
        child: InkWell(
          onTap: onTap,
          borderRadius: NyaaRadii.rMd,
          child: Padding(
            padding: const EdgeInsets.all(NyaaSpace.xxs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: NyaaRadii.rSm,
                      child: NyaaImage(
                        image: image,
                        aspectRatio: NyaaMediaRatio.poster,
                      ),
                    ),
                    if (badge != null)
                      Positioned(
                        top: NyaaSpace.xs,
                        left: NyaaSpace.xs,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: palette.accentSoft,
                            borderRadius: NyaaRadii.rPill,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: NyaaSpace.xs,
                              vertical: NyaaSpace.xxs,
                            ),
                            child: Text(
                              badge!,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: palette.onAccent),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: NyaaSpace.xs),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                if (metadata.isNotEmpty)
                  Text(
                    metadata.join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                if (progress != null) ...[
                  const SizedBox(height: NyaaSpace.xs),
                  NyaaProgressBar(value: progress!),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NyaaWideCard extends StatelessWidget {
  const NyaaWideCard({
    required this.title,
    super.key,
    this.image,
    this.subtitle,
    this.metadata = const [],
    this.trailing,
    this.onTap,
  });

  final String title;
  final ImageProvider<Object>? image;
  final String? subtitle;
  final List<String> metadata;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NyaaSurface(
      padding: EdgeInsets.zero,
      relief: NyaaRelief.flat,
      child: InkWell(
        onTap: onTap,
        borderRadius: NyaaRadii.rMd,
        child: Row(
          children: [
            SizedBox(
              width: 120,
              child: ClipRRect(
                borderRadius: NyaaRadii.rMd,
                child: NyaaImage(
                  image: image,
                  aspectRatio: NyaaMediaRatio.thumbnail,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: NyaaSpace.md,
                  vertical: NyaaSpace.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (metadata.isNotEmpty)
                      Text(
                        metadata.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
            ),
            if (trailing != null)
              Padding(
                padding: const EdgeInsets.all(NyaaSpace.sm),
                child: trailing,
              ),
          ],
        ),
      ),
    );
  }
}

class NyaaProgressCard extends StatelessWidget {
  const NyaaProgressCard({
    required this.title,
    required this.progress,
    super.key,
    this.image,
    this.progressLabel,
    this.subtitle,
    this.onTap,
  });

  final String title;
  final ImageProvider<Object>? image;
  final double progress;
  final String? progressLabel;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NyaaWideCard(
      title: title,
      image: image,
      subtitle: subtitle,
      metadata: [
        progressLabel ?? '${(progress.clamp(0.0, 1.0) * 100).round()} %',
      ],
      onTap: onTap,
      trailing: SizedBox(width: 88, child: NyaaProgressBar(value: progress)),
    );
  }
}

class NyaaReleaseCard extends StatelessWidget {
  const NyaaReleaseCard({
    required this.title,
    required this.chapterTitle,
    required this.releaseLabel,
    super.key,
    this.image,
    this.badge,
    this.onTap,
  });

  final String title;
  final String chapterTitle;
  final String releaseLabel;
  final ImageProvider<Object>? image;
  final String? badge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NyaaWideCard(
      title: title,
      image: image,
      subtitle: chapterTitle,
      metadata: [releaseLabel],
      trailing: badge == null
          ? null
          : Text(badge!, style: Theme.of(context).textTheme.labelSmall),
      onTap: onTap,
    );
  }
}

class NyaaHeroBanner extends StatelessWidget {
  const NyaaHeroBanner({
    required this.title,
    super.key,
    this.image,
    this.subtitle,
    this.metadata = const [],
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
  });

  final String title;
  final ImageProvider<Object>? image;
  final String? subtitle;
  final List<String> metadata;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: constraints.maxWidth / NyaaMediaRatio.backdrop,
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: NyaaRadii.rLg,
                child: NyaaImage(
                  image: image,
                  aspectRatio: NyaaMediaRatio.backdrop,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: NyaaRadii.rLg,
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.82),
                      Colors.transparent,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(NyaaSpace.xl),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: Colors.white),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: NyaaSpace.xs),
                          Text(
                            subtitle!,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.white70),
                          ),
                        ],
                        if (metadata.isNotEmpty) ...[
                          const SizedBox(height: NyaaSpace.xs),
                          Text(
                            metadata.join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.white70),
                          ),
                        ],
                        if (primaryActionLabel != null ||
                            secondaryActionLabel != null) ...[
                          const SizedBox(height: NyaaSpace.md),
                          Wrap(
                            spacing: NyaaSpace.xs,
                            runSpacing: NyaaSpace.xs,
                            children: [
                              if (primaryActionLabel != null)
                                NyaaButton(
                                  label: primaryActionLabel!,
                                  onPressed: onPrimaryAction,
                                ),
                              if (secondaryActionLabel != null)
                                NyaaButton(
                                  label: secondaryActionLabel!,
                                  onPressed: onSecondaryAction,
                                  variant: NyaaButtonVariant.secondary,
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
