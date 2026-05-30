import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/repel_timer_service.dart';

/// A draggable timer bottom sheet that sits above the content and is
/// scrollable — the detail page content scrolls behind it.
class RepelTimerSheet extends StatefulWidget {
  const RepelTimerSheet({super.key});

  @override
  State<RepelTimerSheet> createState() => _RepelTimerSheetState();
}

class _RepelTimerSheetState extends State<RepelTimerSheet>
    with SingleTickerProviderStateMixin {
  final _svc = RepelTimerService.instance;

  // Preset durations in seconds
  static const _presets = [
    (label: '5 dəq', sec: 300),
    (label: '15 dəq', sec: 900),
    (label: '30 dəq', sec: 1800),
    (label: '1 saat', sec: 3600),
    (label: '2 saat', sec: 7200),
    (label: '8 saat', sec: 28800),
  ];

  int _selectedPreset = 1; // default 15 min
  late AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _svc.isRunning.addListener(_onStateChanged);
    _svc.remainingSeconds.addListener(_onStateChanged);
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _svc.isRunning.removeListener(_onStateChanged);
    _svc.remainingSeconds.removeListener(_onStateChanged);
    _pulseCtrl.dispose();
    super.dispose();
  }

  String _format(int secs) {
    final h = secs ~/ 3600;
    final m = (secs % 3600) ~/ 60;
    final s = secs % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get _progress {
    final total = _svc.totalSeconds.value;
    if (total == 0) return 0;
    return 1.0 - (_svc.remainingSeconds.value / total);
  }

  @override
  Widget build(BuildContext context) {
    final isRunning = _svc.isRunning.value;
    final remaining = _svc.remainingSeconds.value;
    final presetSec = _presets[_selectedPreset].sec;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 4),
              child: Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textMuted,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isRunning
                              ? AppColors.accentPrimary.withValues(alpha: 0.15)
                              : AppColors.backgroundCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isRunning
                                ? AppColors.accentPrimary.withValues(alpha: 0.4)
                                : AppColors.borderSubtle,
                          ),
                        ),
                        child: Icon(
                          Icons.timer_outlined,
                          size: 16,
                          color: isRunning
                              ? AppColors.accentPrimary
                              : AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Repel Taymer',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      if (isRunning)
                        _RunningBadge(pulseCtrl: _pulseCtrl),
                    ],
                  ),
                  const SizedBox(height: 16),
  
                  // Circular countdown display
                  if (isRunning) ...[
                    _CountdownDisplay(
                      remaining: remaining,
                      progress: _progress,
                      format: _format,
                      pulseCtrl: _pulseCtrl,
                    ),
                    const SizedBox(height: 16),
                  ] else ...[
                    // Preset selector
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _presets.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 8),
                        itemBuilder: (context, i) {
                          final selected = i == _selectedPreset;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedPreset = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 0),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.accentPrimary
                                    : AppColors.backgroundCard,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: selected
                                      ? Colors.transparent
                                      : AppColors.borderSubtle,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _presets[i].label,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: selected
                                        ? Colors.white
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Arxa fonda işləyir — yatarkən aça bilərsiniz',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
  
                  // Control buttons
                  Row(
                    children: [
                      if (isRunning) ...[
                        Expanded(
                          child: _TimerBtn(
                            label: '⏹  Dayandır',
                            color: AppColors.danger,
                            onTap: () async {
                              await _svc.stop();
                            },
                          ),
                        ),
                      ] else ...[
                        Expanded(
                          child: _TimerBtn(
                            label: '▶  ${_presets[_selectedPreset].label} Başlat',
                            color: AppColors.accentPrimary,
                            onTap: () async {
                              await _svc.start(presetSec);
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Running badge ─────────────────────────────────────────────────────────────

class _RunningBadge extends StatelessWidget {
  final AnimationController pulseCtrl;
  const _RunningBadge({required this.pulseCtrl});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseCtrl,
      builder: (context, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.accentPrimary.withValues(
              alpha: 0.1 + 0.07 * pulseCtrl.value),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.accentPrimary.withValues(
                alpha: 0.3 + 0.2 * pulseCtrl.value),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.accentPrimary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              'AKTİV',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.accentPrimary,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Countdown display ─────────────────────────────────────────────────────────

class _CountdownDisplay extends StatelessWidget {
  final int remaining;
  final double progress;
  final String Function(int) format;
  final AnimationController pulseCtrl;

  const _CountdownDisplay({
    required this.remaining,
    required this.progress,
    required this.format,
    required this.pulseCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 140,
        height: 140,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background circle
            SizedBox.expand(
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: AppColors.borderSubtle,
                valueColor: const AlwaysStoppedAnimation(AppColors.accentPrimary),
                strokeCap: StrokeCap.round,
              ),
            ),
            // Time text
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: pulseCtrl,
                  builder: (context, _) => Text(
                    format(remaining),
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color.lerp(
                        AppColors.textPrimary,
                        AppColors.accentPrimary,
                        pulseCtrl.value * 0.3,
                      ),
                    ),
                  ),
                ),
                Text(
                  'qalır',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Timer button ──────────────────────────────────────────────────────────────

class _TimerBtn extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _TimerBtn({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
