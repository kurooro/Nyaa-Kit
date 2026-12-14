import 'package:flutter/material.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

void main() => runApp(const KitExample());

class KitExample extends StatefulWidget {
  const KitExample({super.key});

  @override
  State<KitExample> createState() => _KitExampleState();
}

class _KitExampleState extends State<KitExample> {
  bool dark = false;
  int destination = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nyaa-Kit Gallery',
      theme: NyaaTheme.light(),
      darkTheme: NyaaTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: NyaaNavigationShell(
        selectedIndex: destination,
        onDestinationSelected: (value) => setState(() => destination = value),
        destinations: const [
          NyaaNavigationDestination(
            icon: Icons.collections_bookmark,
            label: 'Gallery',
          ),
          NyaaNavigationDestination(icon: Icons.tune, label: 'Controls'),
        ],
        child: Builder(
          builder: (context) {
            return SingleChildScrollView(
              child: NyaaPage(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nyaa-Kit Gallery',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: NyaaSpace.lg),
                    NyaaMediaRail(
                      title: 'Content cards',
                      itemHeight: 355,
                      itemCount: 5,
                      itemBuilder: (context, index) => NyaaPosterCard(
                        title: 'Collection ${index + 1}',
                        subtitle: 'Missing-image fallback',
                        badge: 'Demo',
                        onTap: () {},
                      ),
                    ),
                    const NyaaWideCard(
                      title: 'Wide card',
                      subtitle: 'Display data provided by the consumer',
                    ),
                    const SizedBox(height: NyaaSpace.md),
                    const NyaaProgressCard(
                      title: 'Progress card',
                      progress: 0.45,
                      progressLabel: '45 %',
                    ),
                    const SizedBox(height: NyaaSpace.md),
                    const NyaaReleaseCard(
                      title: 'Release card',
                      chapterTitle: 'New item',
                      releaseLabel: 'Today',
                      badge: 'New',
                    ),
                    const SizedBox(height: NyaaSpace.lg),
                    const NyaaHeroBanner(
                      title: 'A shared visual language',
                      subtitle: 'Themes, cards and responsive navigation.',
                    ),
                    const SizedBox(height: NyaaSpace.lg),
                    NyaaSettingsSection(
                      title: 'Appearance',
                      children: [
                        NyaaSettingTile(
                          title: 'Dark theme',
                          trailing: NyaaSwitch(
                            value: dark,
                            onChanged: (value) => setState(() => dark = value),
                          ),
                        ),
                      ],
                    ),
                    NyaaButton(
                      label: 'Open confirmation',
                      onPressed: () => showNyaaConfirmation(
                        context: context,
                        title: 'Generic confirmation',
                        message: 'The consumer supplies this copy.',
                        cancelLabel: 'Cancel',
                        confirmLabel: 'Confirm',
                      ),
                    ),
                    const SizedBox(height: NyaaSpace.lg),
                    const NyaaEmptyState(
                      title: 'Nothing here yet',
                      message: 'A reusable empty state.',
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
