import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/ui/frames/activity_frame.dart';

/// Whether Activity under the devices shows what is over, or only what is
/// going on now. Lines go one by one with ✕, or all at once with Clear.
class ActivitySettings extends StatefulWidget {
  const ActivitySettings({super.key, required this.settings});

  final SettingsStore settings;

  @override
  State<ActivitySettings> createState() => _ActivitySettingsState();
}

class _ActivitySettingsState extends State<ActivitySettings> {
  late bool _shows = widget.settings.get<bool>(ActivityFrame.onHomeKey) ?? true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        SectionTitle(l10n.activityTitle),
        GroupedCard(
          children: [
            SettingSwitchRow(
              title: l10n.settingsActivityShow,
              body: l10n.settingsActivityShowBody,
              value: _shows,
              onChanged: (value) {
                setState(() => _shows = value);
                unawaited(widget.settings.set(ActivityFrame.onHomeKey, value));
              },
            ),
          ],
        ),
      ],
    );
  }
}
