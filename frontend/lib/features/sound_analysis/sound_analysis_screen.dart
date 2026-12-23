import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class SoundAnalysisScreen extends StatefulWidget {
  const SoundAnalysisScreen({super.key});

  @override
  State<SoundAnalysisScreen> createState() => _SoundAnalysisScreenState();
}

class _SoundAnalysisScreenState extends State<SoundAnalysisScreen> {
  String _selectedCondition = 'Idle';

  static const _conditions = ['Idle', 'Acceleration', 'Cold Start', 'RPM Range'];
  static const _soundCategories = [
    'Knocking',
    'Ticking',
    'Rattling',
    'Squealing',
    'Grinding',
    'Hissing',
    'Misfire-related irregularities',
    'Belt-related noises',
  ];

  static const _pipelineStages = [
    '1. Capture audio (microphone / upload)',
    '2. Validate recording quality & clipping',
    '3. Background noise attenuation',
    '4. Extract acoustic features (MFCC / spectral)',
    '5. Analyze frequency patterns',
    '6. Detect repetitive mechanical impulses',
    '7. Compare against verified reference samples',
    '8. Send structured findings to AI engine',
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l.tr('nav_sound'),
            subtitle: 'Acoustic Diagnostic Pipeline • Phase 5 Capture Integration',
            trailing: const StatusBadge(
              label: 'Phase 5 DSP',
              color: AppColors.primaryLight,
              icon: Icons.mic_none,
            ),
          ),
          const SizedBox(height: 12),
          InfoBanner(
            text: l.tr('sound_disclaimer'),
            color: AppColors.warning,
            icon: Icons.hearing_outlined,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recording Condition',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _conditions
                        .map((c) => ChoiceChip(
                              label: Text(c),
                              selected: _selectedCondition == c,
                              onSelected: (_) =>
                                  setState(() => _selectedCondition = c),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Microphone capture for "$_selectedCondition" is scheduled for Phase 5.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.mic),
                        label: Text('Record $_selectedCondition'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Audio file upload and FFT analysis activate in Phase 5.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.upload_file),
                        label: const Text('Upload Audio'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SectionHeader(title: 'Investigated Sound Categories'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _soundCategories
                .map((s) => StatusBadge(label: s, color: AppColors.accentCyan))
                .toList(),
          ),
          const SizedBox(height: 18),
          SectionHeader(title: '8-Stage Audio Processing Pipeline'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _pipelineStages
                    .map(
                      (stage) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.radio_button_unchecked,
                                size: 16, color: AppColors.textMuted),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                stage,
                                style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
